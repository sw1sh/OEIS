(* ::Script:: *)
(* EnrichSequences.wl — Reformat data files and add FormattedWLCode, PureFunction, LLMComment *)
(* Usage: wolframscript -f Scripts/EnrichSequences.wl [dataDir] [maxSequences] *)

$rootDir = DirectoryName[DirectoryName[$InputFileName]];

$dataDir = If[Length[$ScriptCommandLine] >= 2, $ScriptCommandLine[[2]],
  FileNameJoin[{$rootDir, "Data"}]];
$maxSeq = If[Length[$ScriptCommandLine] >= 3, ToExpression[$ScriptCommandLine[[3]]], 50];
$timeLimit = 5;

Print["OEIS Sequence Enrichment"];
Print["  Data dir: ", $dataDir];

(* Write an Association to file with each key on its own line *)
(* Strategy: use ToString[InputForm] for guaranteed valid syntax, then reformat *)
writeFormattedData[file_String, data_Association] :=
  Module[{str},
    str = ToString[data, InputForm];
    (* Insert newlines after each top-level key-value pair *)
    str = StringReplace[str, "<|" -> "<|\n "];
    str = StringReplace[str, "|>" -> "\n|>"];
    (* Put each top-level key on its own line: find ", "key" ->" pattern *)
    str = StringReplace[str, 
      RegularExpression[",\\s*(\"\\w+\"\\s*->)"] :> ",\n $1"];
    Export[file, str, "Text"];
  ];

(* ===== Code cleaning & formatting ===== *)

(* Clean a raw OEIS Mathematica code string: strip author comment, trim *)
cleanCode[code_String] :=
  Module[{c = code},
    (* Remove author/date comments like (* _Name_, Date *) *)
    c = StringReplace[c, RegularExpression["\\(\\*\\s*_[^*]*\\*\\)"] -> ""];
    (* Remove generic comments *)
    c = StringReplace[c, "(*" ~~ Shortest[___] ~~ "*)" -> ""];
    c = StringTrim[c];
    (* Remove trailing semicolon *)
    c = StringReplace[c, RegularExpression[";\\s*$"] -> ""];
    c = StringTrim[c];
    c
  ];

(* Try to format code as a proper WL expression *)
formatCode[code_String] :=
  Module[{clean, expr},
    clean = cleanCode[code];
    If[clean === "", Return[None]];
    (* Try to parse it *)
    expr = Quiet[ToExpression[clean, InputForm, HoldComplete]];
    If[Head[expr] === HoldComplete,
      (* Successfully parsed — return nicely formatted string *)
      ToString[expr[[1]], InputForm],
      (* Couldn't parse — return cleaned string as-is *)
      clean
    ]
  ];

(* ===== Pure function extraction ===== *)

(* Try to extract a pure function a[n] from code *)
extractPureFunction[code_String, knownTerms_List, offset_Integer] :=
  Module[{clean, expr, result, pf},
    clean = cleanCode[code];
    If[clean === "", Return[None]];
    
    (* Strategy 1: If code is Table[f[n], {n, ...}], extract f *)
    pf = extractFromTable[clean];
    If[pf =!= None && verifyPureFunction[pf, knownTerms, offset],
      Return[pf]
    ];
    
    (* Strategy 2: If code is LinearRecurrence[...], wrap it *)
    pf = extractFromLinearRecurrence[clean];
    If[pf =!= None && verifyPureFunction[pf, knownTerms, offset],
      Return[pf]
    ];
    
    (* Strategy 3: Direct formula recognition *)
    pf = extractFromDirectFormula[clean];
    If[pf =!= None && verifyPureFunction[pf, knownTerms, offset],
      Return[pf]
    ];
    
    None
  ];

(* Extract body from Table[body, {n, ...}] *)
extractFromTable[code_String] :=
  Module[{expr, body, var},
    expr = Quiet[ToExpression[code, InputForm, Hold]];
    If[!MatchQ[expr, Hold[Table[_, {_, __}]]],
      Return[None]
    ];
    (* Extract: Table[body, {var, ...}] -> Function[var, body] *)
    With[{held = expr},
      Replace[held,
        Hold[Table[b_, {v_Symbol, ___}]] :>
          ToString[Function @@ Hold[v, b], InputForm],
        {0}
      ] /. Hold[___] -> None
    ]
  ];

(* Wrap LinearRecurrence as a pure function *)
extractFromLinearRecurrence[code_String] :=
  Module[{expr},
    expr = Quiet[ToExpression[code, InputForm, Hold]];
    If[MatchQ[expr, Hold[LinearRecurrence[_, _, _]]],
      With[{held = expr},
        Replace[held,
          Hold[LinearRecurrence[coeffs_, init_, len_]] :>
            ToString[
              Function @@ Hold[n, LinearRecurrence[coeffs, init, n][[n]]],
              InputForm
            ],
          {0}
        ] /. Hold[___] -> None
      ],
      None
    ]
  ];

(* Try to recognize direct formulae *)
extractFromDirectFormula[code_String] :=
  Module[{},
    (* If it's already a Function or contains #...& pattern *)
    If[StringContainsQ[code, "#" ~~ ___ ~~ "&"],
      code,
      None
    ]
  ];

(* Verify a pure function against known terms *)
verifyPureFunction[pfString_String, knownTerms_List, offset_Integer] :=
  Module[{pf, results, n},
    pf = Quiet[ToExpression[pfString]];
    If[pf === $Failed || !MatchQ[pf, _Function], Return[False]];
    
    results = Quiet[TimeConstrained[
      Table[pf[n], {n, offset, offset + Min[10, Length[knownTerms]] - 1}],
      $timeLimit,
      $Failed
    ]];
    
    If[results === $Failed || !ListQ[results], Return[False]];
    results === Take[knownTerms, Length[results]]
  ];

(* ===== Main enrichment loop ===== *)

$dataFiles = Sort[FileNames["A*.wl", FileNameJoin[{$dataDir, "A000"}]]];
$dataFiles = Select[$dataFiles, StringMatchQ[FileNameTake[#], "A" ~~ DigitCharacter .. ~~ ".wl"]&];
$dataFiles = Take[$dataFiles, UpTo[$maxSeq]];

Print["  Processing ", Length[$dataFiles], " files\n"];

$enrichStats = <|"Reformatted" -> 0, "AutoPureFunc" -> 0, "AutoFormatted" -> 0, "NeedsManual" -> 0|>;

Do[
  Module[{data, id, codes, formattedCodes, pureFuncs, offset, bestPF = None},
    data = Quiet[Get[file]];
    If[!AssociationQ[data], Continue[]];
    
    id = data["ID"];
    codes = data["MathematicaCode"];
    offset = If[ListQ[data["Offset"]] && Length[data["Offset"]] >= 1, data["Offset"][[1]], 0];
    
    (* Format each code block *)
    formattedCodes = If[codes =!= {} && ListQ[codes],
      (formatCode[#]& /@ codes) // DeleteCases[None],
      {}
    ];
    
    (* Try to extract pure function from each code block *)
    If[codes =!= {} && ListQ[codes],
      Do[
        Module[{pf},
          pf = Quiet[extractPureFunction[c, data["Sequence"], offset]];
          If[pf =!= None, bestPF = pf; Break[]];
        ],
        {c, codes}
      ];
    ];
    
    (* Update data *)
    data["FormattedWLCode"] = If[formattedCodes =!= {}, formattedCodes, Missing["NotAvailable"]];
    
    If[bestPF =!= None,
      data["PureFunction"] = bestPF;
      $enrichStats["AutoPureFunc"]++;
      ,
      data["PureFunction"] = Missing["NotAvailable"];
      $enrichStats["NeedsManual"]++;
    ];
    
    If[formattedCodes =!= {}, $enrichStats["AutoFormatted"]++];
    
    (* Write reformatted file *)
    writeFormattedData[file, data];
    $enrichStats["Reformatted"]++;
    
    Print["  ", id, ": ",
      If[formattedCodes =!= {}, ToString[Length[formattedCodes]] <> " formatted", "no code"],
      If[bestPF =!= None, " | PureFunc ✓", " | PureFunc ✗"]
    ];
  ],
  {file, $dataFiles}
];

Print["\n=== Enrichment Complete ==="];
Print["  Reformatted:  ", $enrichStats["Reformatted"]];
Print["  Auto-formatted code: ", $enrichStats["AutoFormatted"]];
Print["  Auto pure functions: ", $enrichStats["AutoPureFunc"]];
Print["  Needs manual:        ", $enrichStats["NeedsManual"]];
