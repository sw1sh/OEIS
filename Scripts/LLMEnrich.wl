(* ::Script:: *)
(* LLMEnrich.wl — Batch enrichment via Gemini (AG Cloud Code API) *)
(* Usage: wolframscript -f Scripts/LLMEnrich.wl [dataDir] [batchSize] [startIndex] [--strict] *)
(* --strict: exit on first parse failure for incremental fix-and-resume workflow *)

$rootDir = DirectoryName[DirectoryName[$InputFileName]];

$dataDir = If[Length[$ScriptCommandLine] >= 2, $ScriptCommandLine[[2]],
  FileNameJoin[{$rootDir, "Data"}]];
$batchSize = If[Length[$ScriptCommandLine] >= 3, ToExpression[$ScriptCommandLine[[3]]], 50];
$startIndex = If[Length[$ScriptCommandLine] >= 4, ToExpression[$ScriptCommandLine[[4]]], 1];
$strictMode = MemberQ[$ScriptCommandLine, "--strict"];
$rateLimit = 0.2; (* seconds between requests *)

Print["OEIS LLM Enrichment"];
Print["  Data dir: ", $dataDir];
Print["  Batch:    ", $batchSize, " (starting at index ", $startIndex, ")"];
If[$strictMode, Print["  Mode:     STRICT (exit on first failure)"]];

(* ===== Auth: Extract token from AG SQLite DB ===== *)

$agDBPath = FileNameJoin[{$HomeDirectory, 
  "Library", "Application Support", "Antigravity", "User", "globalStorage", "state.vscdb"}];

getAGToken[] := Module[{db, row, auth},
  Needs["DatabaseLink`"];
  db = OpenSQLConnection[
    JDBC["SQLite", $agDBPath]
  ];
  If[!DatabaseLink`ValidSQLConnectionQ[db],
    (* Fallback: use sqlite3 CLI *)
    Return[getAGTokenCLI[]];
  ];
  row = SQLExecute[db, 
    "SELECT value FROM ItemTable WHERE key = 'antigravityAuthStatus'"];
  CloseSQLConnection[db];
  If[row === {} || row === $Failed, Return[$Failed]];
  auth = Quiet[ImportString[row[[1, 1]], "RawJSON"]];
  If[!AssociationQ[auth] || !KeyExistsQ[auth, "apiKey"], Return[$Failed]];
  auth["apiKey"]
];

(* Fallback: use sqlite3 CLI *)
getAGTokenCLI[] := Module[{result, auth},
  result = RunProcess[{"sqlite3", $agDBPath, 
    "SELECT value FROM ItemTable WHERE key = 'antigravityAuthStatus'"}, "StandardOutput"];
  If[result === "" || result === $Failed, Return[$Failed]];
  auth = Quiet[ImportString[StringTrim[result], "RawJSON"]];
  If[!AssociationQ[auth] || !KeyExistsQ[auth, "apiKey"], Return[$Failed]];
  auth["apiKey"]
];

Print["  Fetching AG auth token..."];
$token = getAGTokenCLI[];
If[$token === $Failed,
  Print["  ERROR: Could not extract auth token from AG database."];
  Print["  Ensure Antigravity is running and authenticated."];
  Exit[1];
];
Print["  Token obtained (", StringLength[$token], " chars)"];

(* ===== Cloud Code API ===== *)

$cloudCodeEndpoint = "https://daily-cloudcode-pa.googleapis.com/v1internal:generateContent";
$model = "gemini-3-flash";
$defaultProjectId = "rising-fact-p41fc";

(* Discover real project ID via loadCodeAssist *)
discoverProjectId[token_String] := Module[{headers, resp, data, pid},
  headers = {
    "Authorization" -> "Bearer " <> token,
    "Content-Type" -> "application/json",
    "User-Agent" -> "antigravity/1.11.5 darwin/arm64",
    "X-Goog-Api-Client" -> "google-cloud-sdk vscode_cloudshelleditor/0.1"
  };
  Catch[
    Do[
      resp = Quiet@URLRead[HTTPRequest[ep <> "/v1internal:loadCodeAssist",
        <|Method -> "POST", "Headers" -> headers,
          "Body" -> ExportString[<|"metadata" -> <|
            "ideType" -> "IDE_UNSPECIFIED", "platform" -> "PLATFORM_UNSPECIFIED",
            "pluginType" -> "GEMINI", "duetProject" -> $defaultProjectId
          |>|>, "RawJSON"]
        |>], ProgressReporting -> False];
      If[resp["StatusCode"] === 200,
        data = Quiet[ImportString[resp["Body"], "RawJSON"]];
        pid = data["cloudaicompanionProject"];
        If[StringQ[pid], Print["  Discovered project: ", pid]; Throw[pid]];
      ];
    , {ep, {"https://daily-cloudcode-pa.googleapis.com", "https://cloudcode-pa.googleapis.com"}}];
    Print["  Using default project: ", $defaultProjectId];
    $defaultProjectId
  ]
];

Print["  Discovering project ID..."];
$projectId = discoverProjectId[$token];

callGemini[prompt_String] := Module[{payload, headers, response, body, candidate, text},
  payload = ExportString[<|
    "project" -> $projectId,
    "model" -> $model,
    "request" -> <|
      "contents" -> {<|
        "role" -> "user",
        "parts" -> {<|"text" -> prompt|>}
      |>},
      "systemInstruction" -> <|
        "role" -> "user",
        "parts" -> {<|"text" -> "You are a Wolfram Language expert. Return only valid Wolfram Language code as requested. No markdown, no explanation."|>}
      |>,
      "generationConfig" -> <|
        "maxOutputTokens" -> 2048
      |>
    |>,
    "userAgent" -> "oeis-enrichment",
    "requestType" -> "agent"
  |>, "RawJSON"];
  
  headers = {
    "Authorization" -> "Bearer " <> $token,
    "Content-Type" -> "application/json",
    "User-Agent" -> "antigravity/1.11.5 darwin/arm64",
    "X-Goog-Api-Client" -> "google-cloud-sdk vscode_cloudshelleditor/0.1",
    "Client-Metadata" -> ExportString[<|
      "ideType" -> "IDE_UNSPECIFIED",
      "platform" -> "PLATFORM_UNSPECIFIED",
      "pluginType" -> "GEMINI"
    |>, "RawJSON"]
  };
  
  (* Try both endpoints *)
  Module[{endpoints = {
    "https://daily-cloudcode-pa.googleapis.com/v1internal:generateContent",
    "https://cloudcode-pa.googleapis.com/v1internal:generateContent"
  }},
    Do[
      response = URLRead[
        HTTPRequest[ep, <|
          Method -> "POST",
          "Headers" -> headers,
          "Body" -> payload
        |>],
        ProgressReporting -> False
      ];
      If[response["StatusCode"] === 200, Break[]];
    , {ep, endpoints}];
  ];
  
  If[response["StatusCode"] =!= 200,
    If[$firstError === True,
      Print["  First error body: ", StringTake[response["Body"], UpTo[300]]];
      $firstError = False;
    ];
    Return[<|"Error" -> response["StatusCode"], "Body" -> StringTake[response["Body"], UpTo[200]]|>]
  ];
  
  body = ImportString[response["Body"], "RawJSON"];
  
  (* Extract text from response *)
  candidate = body[["response", "candidates", 1]] // Quiet;
  If[!AssociationQ[candidate], Return[<|"Error" -> "NoCandidateInResponse"|>]];
  
  text = "";
  Scan[
    If[KeyExistsQ[#, "text"] && !TrueQ[#["thought"]], text = text <> #["text"]]&,
    candidate[["content", "parts"]]
  ];

  <|"Text" -> StringTrim[text], 
    "InputTokens" -> body[["response", "usageMetadata", "promptTokenCount"]] // Quiet,
    "OutputTokens" -> body[["response", "usageMetadata", "candidatesTokenCount"]] // Quiet
  |>
];

(* ===== Enrichment prompt builder ===== *)

buildPrompt[data_Association] := 
  StringJoin[
    "Given this OEIS sequence data, return a Wolfram Association with three keys:\n",
    "1. \"PureFunction\" -> a Function[n, ...] that computes a(n), or Missing[\"NotAvailable\"] if no closed form exists\n",
    "2. \"LLMComment\" -> a one-line string explaining what the sequence computes and what approach the PureFunction uses\n",
    "3. \"Classification\" -> one of: \"Arithmetic\", \"Combinatorial\", \"NumberTheoretic\", \"Algebraic\", \"Analytic\", \"Recursive\", \"Other\"\n\n",
    "Return ONLY the Association, like: <|\"PureFunction\" -> \"Function[n, ...]\", \"LLMComment\" -> \"...\", \"Classification\" -> \"...\"|>\n\n",
    "Sequence ID: ", data["ID"], "\n",
    "Name: ", data["Name"], "\n",
    "First terms: ", ToString[Take[data["Sequence"], UpTo[15]]], "\n",
    "Offset: ", ToString[data["Offset"]], "\n",
    If[data["Formulae"] =!= {},
      "Formulae:\n" <> StringRiffle[Take[data["Formulae"], UpTo[3]], "\n"] <> "\n",
      ""
    ],
    If[data["MathematicaCode"] =!= {} && ListQ[data["MathematicaCode"]],
      "Mathematica code:\n" <> StringRiffle[Take[data["MathematicaCode"], UpTo[3]], "\n"] <> "\n",
      "No Mathematica code available.\n"
    ]
  ];

(* ===== Formatted file writer ===== *)

writeFormattedData[file_String, data_Association] :=
  Module[{str},
    str = ToString[data, InputForm];
    str = StringReplace[str, "<|" -> "<|\n "];
    str = StringReplace[str, "|>" -> "\n|>"];
    str = StringReplace[str, 
      RegularExpression[",\\s*(\"\\w+\"\\s*->)"] :> ",\n $1"];
    Export[file, str, "Text"];
  ];

(* ===== Main enrichment loop ===== *)

(* Find all data files that need enrichment *)
$allDirs = Sort[FileNames["A*", $dataDir, {1}]];
$allFiles = {};
Do[
  $allFiles = Join[$allFiles, 
    Sort[Select[FileNames["A*.wl", dir], 
      StringMatchQ[FileNameTake[#], "A" ~~ DigitCharacter .. ~~ ".wl"]&]]
  ],
  {dir, $allDirs}
];

(* Apply start index and batch size *)
$allFiles = Take[Drop[$allFiles, $startIndex - 1], UpTo[$batchSize]];
Print["  Files to process: ", Length[$allFiles]];

$firstError = True;
$stats = <|
  "Processed" -> 0, "Enriched" -> 0, "Skipped" -> 0,
  "Errors" -> 0, "TotalInputTokens" -> 0, "TotalOutputTokens" -> 0
|>;

Do[
  Module[{data, prompt, response, enrichment, parsed},
    data = Quiet[Get[file]];
    If[!AssociationQ[data], 
      $stats["Errors"]++; Continue[]
    ];
    
    (* Skip if already has LLM enrichment *)
    If[KeyExistsQ[data, "LLMComment"] && !MissingQ[data["PureFunction"]],
      $stats["Skipped"]++;
      Continue[];
    ];
    
    (* Build and send prompt *)
    prompt = buildPrompt[data];
    response = callGemini[prompt];
    
    If[KeyExistsQ[response, "Error"],
      Print["  ERROR on ", data["ID"], ": ", response["Error"]];
      $stats["Errors"]++;
      (* If rate limited, wait and retry *)
      If[response["Error"] === 429,
        Print["  Rate limited, waiting 30s..."];
        Pause[30];
      ];
      Continue[];
    ];
    
    (* Track tokens *)
    $stats["TotalInputTokens"] += response["InputTokens"] /. _Missing -> 0;
    $stats["TotalOutputTokens"] += response["OutputTokens"] /. _Missing -> 0;
    
    (* Parse LLM response as WL Association *)
    (* Strip markdown code fences if present *)
    With[{rawText = response["Text"]},
      Module[{cleanText = rawText},
        (* Remove ```wolfram ... ``` or ```wl ... ``` fences *)
        cleanText = StringReplace[cleanText, 
          RegularExpression["(?s)```(?:wolfram|wl|mathematica)?\\s*\\n?(.*?)\\n?```"] :> "$1"];
        (* Try to extract <|...|> pattern from the text *)
        With[{assocMatch = StringCases[cleanText, 
          RegularExpression["(?s)(<\\|.*\\|>)"] :> "$1"]},
          If[assocMatch =!= {},
            parsed = Quiet[ToExpression[First[assocMatch]]];
          ,
            parsed = Quiet[ToExpression[StringTrim[cleanText]]];
          ];
        ];
      ];
    ];
    
    If[AssociationQ[parsed],
      (* Merge enrichment into data *)
      If[KeyExistsQ[parsed, "PureFunction"] && parsed["PureFunction"] =!= Missing["NotAvailable"],
        (* Convert PureFunction string to HoldForm expr *)
        Module[{pfExpr},
          pfExpr = If[StringQ[parsed["PureFunction"]],
            Quiet[ToExpression[parsed["PureFunction"], InputForm, HoldForm]],
            parsed["PureFunction"]
          ];
          If[MatchQ[pfExpr, _HoldForm],
            data["PureFunction"] = pfExpr,
            data["PureFunction"] = Missing["ParseFailed"]
          ];
        ];
      ];
      If[KeyExistsQ[parsed, "LLMComment"],
        data["LLMComment"] = parsed["LLMComment"];
      ];
      If[KeyExistsQ[parsed, "Classification"],
        data["SequenceClassification"] = parsed["Classification"];
      ];
      
      writeFormattedData[file, data];
      $stats["Enriched"]++;
      Print["  ", data["ID"], ": enriched (",
        If[KeyExistsQ[parsed, "PureFunction"] && parsed["PureFunction"] =!= Missing["NotAvailable"],
          "PF ✓", "PF ✗"], ", ",
        Lookup[parsed, "Classification", "?"], ")"];
    ,
      Print["  ", data["ID"], ": PARSE FAILED - ", StringTake[response["Text"], UpTo[100]]];
      $stats["Errors"]++;
      If[$strictMode,
        Print["\n  STRICT MODE: Stopping at ", data["ID"], ". Fix manually, then resume with startIndex=", $stats["Processed"] + $stats["Skipped"] + $stats["Errors"] + $startIndex];
        Break[];
      ];
    ];
    
    $stats["Processed"]++;
    
    (* Rate limit *)
    Pause[$rateLimit];
  ],
  {file, $allFiles}
];

Print["\n=== LLM Enrichment Complete ==="];
Print["  Processed:     ", $stats["Processed"]];
Print["  Enriched:      ", $stats["Enriched"]];
Print["  Skipped:       ", $stats["Skipped"]];
Print["  Errors:        ", $stats["Errors"]];
Print["  Input tokens:  ", $stats["TotalInputTokens"]];
Print["  Output tokens: ", $stats["TotalOutputTokens"]];
