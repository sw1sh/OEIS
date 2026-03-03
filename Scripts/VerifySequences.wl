(* ::Script:: *)
(* VerifySequences.wl — Test WL code for each sequence against known terms *)
(* Usage: wolframscript -f Scripts/VerifySequences.wl [dataDir] [maxSequences] [timeLimit] *)

$rootDir = DirectoryName[DirectoryName[$InputFileName]];

(* Defaults *)
$dataDir = If[Length[$ScriptCommandLine] >= 2, $ScriptCommandLine[[2]],
  FileNameJoin[{$rootDir, "Data"}]];
$maxSeq = If[Length[$ScriptCommandLine] >= 3, ToExpression[$ScriptCommandLine[[3]]], All];
$timeLimit = If[Length[$ScriptCommandLine] >= 4, ToExpression[$ScriptCommandLine[[4]]], 5]; (* seconds per code block *)

Print["OEIS Sequence Verification"];
Print["  Data dir:    ", $dataDir];
Print["  Time limit:  ", $timeLimit, "s per code block"];

(* Find data files *)
$dataFiles = Sort[FileNames["A*.wl", $dataDir, Infinity]];
(* Exclude build_stats.wl *)
$dataFiles = Select[$dataFiles, StringMatchQ[FileNameTake[#], "A" ~~ DigitCharacter .. ~~ ".wl"]&];

Print["  Found ", Length[$dataFiles], " data files"];

If[$maxSeq =!= All,
  $dataFiles = Take[$dataFiles, UpTo[$maxSeq]];
  Print["  Testing first ", Length[$dataFiles]];
];

(* Report structure *)
$report = <|
  "Total" -> Length[$dataFiles],
  "Tested" -> 0,
  "NoWLCode" -> 0,
  "Success" -> 0,
  "Partial" -> 0,
  "Failed" -> 0,
  "Timeout" -> 0,
  "Error" -> 0,
  "Details" -> <||>
|>;

(* Try to evaluate a single WL code string and compare against known terms *)
verifyCodeBlock[code_String, knownTerms_List, offset_Integer] :=
  Module[{result, generated, cleanCode, status = "Unknown", match = 0, detail = ""},
    cleanCode = cleanWLCode[code];
    If[cleanCode === None, Return[<|"Status" -> "Unparseable", "Match" -> 0, "Detail" -> "Could not clean code"|>]];
    
    result = Quiet[
      TimeConstrained[
        Check[
          ToExpression[cleanCode],
          $Failed
        ],
        $timeLimit,
        $TimedOut
      ]
    ];
    
    Which[
      result === $TimedOut,
        status = "Timeout"; detail = "Exceeded " <> ToString[$timeLimit] <> "s",
      result === $Failed,
        status = "Error"; detail = "Evaluation error",
      !ListQ[result],
        status = "NonList"; detail = "Result is not a list: " <> ToString[Head[result]],
      True,
        (* Compare against known terms *)
        With[{overlap = Min[Length[result], Length[knownTerms]]},
          If[overlap >= 4,
            match = Total[Boole[MapThread[SameQ, {Take[result, overlap], Take[knownTerms, overlap]}]]] / overlap // N;
            status = Which[
              match >= 0.99, "Match",
              match >= 0.8, "Partial",
              True, "Mismatch"
            ];
            detail = ToString[NumberForm[100 match, {4,1}]] <> "% match over " <> ToString[overlap] <> " terms";
            ,
            status = "TooFew"; detail = "Only " <> ToString[overlap] <> " terms to compare";
          ]
        ]
    ];
    
    <|"Status" -> status, "Match" -> match, "Detail" -> detail|>
  ];

(* Strip author comments like (* _Author Name_, Date *) and clean up code *)
cleanWLCode[code_String] :=
  Module[{clean},
    clean = StringReplace[code, {
      "(* " ~~ Shortest[___] ~~ " *)" -> "",
      (* Remove trailing semicolons that prevent output *)
      RegularExpression["\\s*;\\s*$"] -> ""
    }];
    clean = StringTrim[clean];
    If[clean === "", None, clean]
  ];

(* Process each sequence *)
Do[
  Module[{data, id, knownTerms, codes, offset, seqResults, bestResult},
    data = Quiet[Get[file]];
    If[!AssociationQ[data], Continue[]];
    
    id = data["ID"];
    knownTerms = data["Sequence"];
    offset = If[ListQ[data["Offset"]] && Length[data["Offset"]] >= 1, data["Offset"][[1]], 0];
    codes = data["MathematicaCode"];
    
    If[codes === {} || !ListQ[codes],
      $report["NoWLCode"]++;
      $report["Details"][id] = <|"Status" -> "NoCode"|>;
      Continue[];
    ];
    
    $report["Tested"]++;
    
    (* Test each code block *)
    seqResults = verifyCodeBlock[#, knownTerms, offset]& /@ codes;
    
    (* Best result *)
    bestResult = First[SortBy[seqResults, Switch[#["Status"], "Match", 0, "Partial", 1, _, 2]&]];
    
    $report["Details"][id] = <|
      "BestStatus" -> bestResult["Status"],
      "BestMatch" -> bestResult["Match"],
      "BestDetail" -> bestResult["Detail"],
      "CodeBlockCount" -> Length[codes],
      "AllResults" -> (#["Status"]& /@ seqResults)
    |>;
    
    Switch[bestResult["Status"],
      "Match", $report["Success"]++,
      "Partial", $report["Partial"]++,
      "Timeout", $report["Timeout"]++,
      "Error", $report["Error"]++,
      _, $report["Failed"]++
    ];
    
    (* Progress *)
    If[Mod[$report["Tested"], 1000] === 0,
      Print["  Progress: ", $report["Tested"], " tested | ",
        $report["Success"], " match | ",
        $report["Failed"] + $report["Error"], " fail | ",
        $report["Timeout"], " timeout"];
    ];
  ],
  {file, $dataFiles}
];

(* Print report *)
Print["\n=== Verification Report ==="];
Print["  Total files:    ", $report["Total"]];
Print["  No WL code:     ", $report["NoWLCode"]];
Print["  Tested:         ", $report["Tested"]];
Print["  ---"];
Print["  Full match:     ", $report["Success"], " (", 
  If[$report["Tested"] > 0, NumberForm[100. $report["Success"]/$report["Tested"], {4,1}], "N/A"], "%)"];
Print["  Partial match:  ", $report["Partial"]];
Print["  Failed/Other:   ", $report["Failed"]];
Print["  Timeout:        ", $report["Timeout"]];
Print["  Error:          ", $report["Error"]];

(* Save detailed report *)
$reportFile = FileNameJoin[{$dataDir, "verification_report.wl"}];
Put[$report, $reportFile];
Print["\nDetailed report saved to ", $reportFile];

(* Show some failures for debugging *)
$failures = Select[$report["Details"], KeyExistsQ[#, "BestStatus"] && #["BestStatus"] =!= "Match"&];
If[Length[$failures] > 0,
  Print["\n--- Sample non-matches (first 10) ---"];
  KeyValueMap[
    Print["  ", #1, ": ", #2["BestStatus"], " — ", #2["BestDetail"]]&,
    Take[$failures, UpTo[10]]
  ];
];
