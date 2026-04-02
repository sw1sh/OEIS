(* ::Script:: *)
(* LLMEnrich.wl — Batch enrichment via Wolfram LLMSynthesize *)
(* Usage: wolframscript -f Scripts/LLMEnrich.wl [dataDir] [startIndex] [--lenient] [--model "spec"] *)
(* Default: strict mode (exit on first failure). Use --lenient to skip failures. *)
(* Model: any WL LLMSynthesize model spec, e.g. {"Anthropic","claude-sonnet-4-20250514"} *)

$rootDir = DirectoryName[DirectoryName[$InputFileName]];

$dataDir = If[Length[$ScriptCommandLine] >= 2, $ScriptCommandLine[[2]],
  FileNameJoin[{$rootDir, "Data"}]];
$startIndex = If[Length[$ScriptCommandLine] >= 3 && StringMatchQ[$ScriptCommandLine[[3]], DigitCharacter..],
  ToExpression[$ScriptCommandLine[[3]]], 1];
$strictMode = !MemberQ[$ScriptCommandLine, "--lenient"];
$maxRetries = 3;
$rateLimit = 0.5; (* seconds between requests *)

(* Parse --model flag *)
$modelSpec = Automatic;
Module[{pos},
  pos = Position[$ScriptCommandLine, "--model"];
  If[pos =!= {} && pos[[1, 1]] + 1 <= Length[$ScriptCommandLine],
    $modelSpec = ToExpression[$ScriptCommandLine[[pos[[1, 1]] + 1]]];
  ];
];

Print["OEIS LLM Enrichment"];
Print["  Data dir:  ", $dataDir];
Print["  Start at:  ", $startIndex];
Print["  Mode:      ", If[$strictMode, "STRICT (exit on first failure)", "LENIENT (skip failures)"]];
Print["  Model:     ", $modelSpec];

(* ===== Load helpers ===== *)

Get[FileNameJoin[{$rootDir, "Kernel", "Helpers.wl"}]];

(* ===== System prompt ===== *)

$systemPrompt = "You are a Wolfram Language expert that converts existing code into PureFunction expressions.
Your ONLY output is a single raw Wolfram Language Association. No markdown, no code fences, no explanation.
Output format: <|\"PureFunction\" -> Function[n, ...], \"LLMComment\" -> \"...\", \"Classification\" -> \"...\"|>

CRITICAL RULES:
- ALWAYS translate the existing Mathematica code if available — do NOT invent your own formula.
- If the Mathematica code defines a[n_] := ..., convert it directly to Function[n, ...].
- If no Mathematica code exists, translate PARI or Java code to Wolfram Language.
- Only derive a formula from scratch as an absolute last resort.
- The PureFunction MUST match the first terms given. If you are unsure, return Missing[\"NotAvailable\"].
- Use ONLY real built-in Wolfram Language functions. Do NOT invent functions.";

(* ===== LLM call via LLMSynthesize ===== *)

callLLM[prompt_String] := Module[{result},
  result = Quiet[
    LLMSynthesize[
      {<|"Role" -> "System", "Content" -> $systemPrompt|>,
       <|"Role" -> "User", "Content" -> prompt|>},
      LLMEvaluator -> <|"Model" -> $modelSpec, "MaxTokens" -> 2048|>
    ]
  ];
  If[StringQ[result],
    <|"Text" -> StringTrim[result]|>,
    <|"Error" -> ToString[result]|>
  ]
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

(* Apply start index *)
$allFiles = Drop[$allFiles, $startIndex - 1];
Print["  Files to process: ", Length[$allFiles]];

$stats = <|
  "Processed" -> 0, "Enriched" -> 0, "Skipped" -> 0, "Errors" -> 0
|>;

Do[
  Module[{data, prompt, response, enrichment, parsed},
    data = Quiet[Get[file]];
    If[!AssociationQ[data],
      $stats["Errors"]++; Continue[]
    ];

    (* Skip if already has LLM enrichment *)
    If[KeyExistsQ[data, "LLMComment"] && data["LLMComment"] =!= "" &&
       KeyExistsQ[data, "PureFunction"] && !MissingQ[data["PureFunction"]],
      $stats["Skipped"]++;
      Continue[];
    ];

    (* Check for Unparseable code — halt to improve parser *)
    If[KeyExistsQ[data, "FormattedWLCode"] && KeyExistsQ[data["FormattedWLCode"], "Unparseable"],
      Print["  ", data["ID"], ": HAS UNPARSEABLE CODE - improve parser first"];
      Print["    Raw: ", StringTake[ToString[data["FormattedWLCode"]["Unparseable"]], UpTo[150]]];
      $stats["Errors"]++;
      If[$strictMode,
        Print["\n  Stopping. Fix parser for ", data["ID"], ", then resume with startIndex=", $stats["Processed"] + $stats["Skipped"] + $stats["Errors"] + $startIndex];
        Break[];
      ];
      Continue[];
    ];

    (* Build and send prompt with up to $maxRetries attempts *)
    prompt = buildPrompt[data];
    parsed = None;

    Do[
      response = callLLM[prompt];

      If[KeyExistsQ[response, "Error"],
        Print["  ", data["ID"], " attempt ", attempt, ": API error ", response["Error"]];
        Pause[5];
        Continue[];
      ];

      (* Parse LLM response *)
      Module[{cleanText = response["Text"]},
        (* Strip markdown code fences *)
        cleanText = StringReplace[cleanText,
          RegularExpression["(?s)```(?:wolfram|wl|mathematica)?\\s*\\n?(.*?)\\n?```"] :> "$1"];
        (* Strip markdown bullets and leading whitespace *)
        cleanText = StringReplace[cleanText,
          RegularExpression["(?m)^[\\s*\\-]+"] :> ""];
        (* Strip backtick-wrapped inline code *)
        cleanText = StringReplace[cleanText, "`" -> ""];
        (* Try to extract <|...|> pattern *)
        With[{assocMatch = StringCases[cleanText,
          RegularExpression["(?s)(<\\|.*\\|>)"] :> "$1"]},
          If[assocMatch =!= {},
            parsed = Quiet[ToExpression[First[assocMatch]]],
            (* Last resort: try wrapping key-value pairs in <|...|> *)
            Module[{kvMatch},
              kvMatch = StringCases[cleanText,
                RegularExpression["(?s)(\"PureFunction\"\\s*->.*\"Classification\"\\s*->\\s*\"\\w+\")"] :> "$1"];
              If[kvMatch =!= {},
                parsed = Quiet[ToExpression["<|" <> First[kvMatch] <> "|>"]],
                parsed = Quiet[ToExpression[StringTrim[cleanText]]]
              ];
            ];
          ];
        ];
      ];

      If[AssociationQ[parsed], Break[]];

      Print["  ", data["ID"], " attempt ", attempt, "/", $maxRetries, ": parse failed, retrying..."];
      parsed = None;
      Pause[1];
    , {attempt, $maxRetries}];

    If[AssociationQ[parsed],
      (* Merge enrichment into data *)
      If[KeyExistsQ[parsed, "PureFunction"] && parsed["PureFunction"] =!= Missing["NotAvailable"],
        Module[{pfExpr},
          pfExpr = If[StringQ[parsed["PureFunction"]],
            Quiet[ToExpression[parsed["PureFunction"], InputForm]],
            parsed["PureFunction"]
          ];
          If[MatchQ[pfExpr, _Function],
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
          "PF ok", "PF missing"], ", ",
        Lookup[parsed, "Classification", "?"], ")"];
    ,
      Print["  ", data["ID"], ": FAILED after ", $maxRetries, " attempts"];
      If[response =!= None && KeyExistsQ[response, "Text"],
        Print["    Last response: ", StringTake[response["Text"], UpTo[150]]];
      ];
      $stats["Errors"]++;
      If[$strictMode,
        Print["\n  Stopping at ", data["ID"], ". Fix manually or improve parser, then resume with startIndex=", $stats["Processed"] + $stats["Skipped"] + $stats["Errors"] + $startIndex];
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
