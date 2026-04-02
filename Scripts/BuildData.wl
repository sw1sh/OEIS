(* ::Script:: *)
(* BuildData.wl — Batch parse .seq files and write per-sequence .wl data files *)
(* Usage: wolframscript -f Scripts/BuildData.wl [seqDir] [outDir] [batchSize] *)

$rootDir = DirectoryName[DirectoryName[$InputFileName]];

(* Load parser *)
Get[FileNameJoin[{$rootDir, "Kernel", "OEISParser.wl"}]];

(* Defaults *)
$seqDir = If[Length[$ScriptCommandLine] >= 2, $ScriptCommandLine[[2]],
  FileNameJoin[{$rootDir, "vendor", "oeisdata", "seq"}]];
$outDir = If[Length[$ScriptCommandLine] >= 3, $ScriptCommandLine[[3]],
  FileNameJoin[{$rootDir, "Data"}]];
$batchSize = If[Length[$ScriptCommandLine] >= 4, ToExpression[$ScriptCommandLine[[4]]], All];

(* Formatted file writer: split at every Association key *)
writeFormattedData[file_String, data_Association] :=
  Module[{str, nl},
    nl = FromCharacterCode[10];
    str = ToString[data, InputForm];
    str = StringReplace[str, "<|" -> "<|" <> nl <> " "];
    str = StringReplace[str, "|>" -> nl <> "|>"];
    (* Split at every top-level Association key: ", "Key" -> " *)
    str = StringReplace[str, 
      RegularExpression[",\\s*(\"[A-Z]\\w*\"\\s*->)"] :> "," <> nl <> " $1"
    ];
    Export[file, str, "Text"];
  ];

Print["OEIS BuildData"];
Print["  Source: ", $seqDir];
Print["  Output: ", $outDir];

(* Find all .seq files *)
$seqFiles = Sort[FileNames["*.seq", $seqDir, Infinity]];
Print["  Found ", Length[$seqFiles], " .seq files"];

If[$batchSize =!= All,
  $seqFiles = Take[$seqFiles, UpTo[$batchSize]];
  Print["  Processing first ", Length[$seqFiles], " files"];
];

(* Stats tracking *)
$stats = <|
  "Total" -> Length[$seqFiles],
  "Parsed" -> 0,
  "Failed" -> 0,
  "HasWLCode" -> 0,
  "HasFormula" -> 0,
  "HasPARI" -> 0,
  "HasMaple" -> 0,
  "Keywords" -> <||>,
  "Languages" -> <||>,
  "FailedFiles" -> {},
  "CodeClassifications" -> <||>
|>;

(* Process each file *)
Do[
  Module[{data, outSubDir, outFile, id, classif},
    (* Parse *)
    data = Quiet[OEIS`OEISParser`ParseOEISSeqFile[file]];
    If[data === $Failed,
      $stats["Failed"]++;
      AppendTo[$stats["FailedFiles"], file];
      Continue[];
    ];
    
    $stats["Parsed"]++;
    id = data["ID"];
    
    (* Track stats *)
    If[data["MathematicaCode"] =!= {}, $stats["HasWLCode"]++];
    If[data["Formulae"] =!= {}, $stats["HasFormula"]++];
    If[KeyExistsQ[data["OtherCode"], "PARI"], $stats["HasPARI"]++];
    If[data["MapleCode"] =!= {}, $stats["HasMaple"]++];
    
    (* Track keywords *)
    Scan[(
      $stats["Keywords"][#] = Lookup[$stats["Keywords"], #, 0] + 1;
    )&, data["Keywords"]];
    
    (* Track languages *)
    Scan[(
      $stats["Languages"][#] = Lookup[$stats["Languages"], #, 0] + 1;
    )&, Keys[data["OtherCode"]]];
    
    (* Classify WL code using new structured parser *)
    If[data["MathematicaCode"] =!= {},
      data["FormattedWLCode"] = OEIS`OEISParser`ParseFormattedWLCode[data["MathematicaCode"]];
      (* Track per-class counts *)
      Scan[(
        $stats["CodeClassifications"][#] = Lookup[$stats["CodeClassifications"], #, 0] + 1;
      )&, Keys[data["FormattedWLCode"]]];
      ,
      data["FormattedWLCode"] = <||>;
    ];
    
    (* Write output file *)
    outSubDir = FileNameJoin[{$outDir, StringTake[id, 4]}];
    If[!DirectoryQ[outSubDir], CreateDirectory[outSubDir]];
    outFile = FileNameJoin[{outSubDir, id <> ".wl"}];
    
    (* Preserve existing enrichment fields if file already exists *)
    If[FileExistsQ[outFile],
      Module[{existing},
        existing = Quiet[Get[outFile]];
        If[AssociationQ[existing],
          Scan[
            If[KeyExistsQ[existing, #], data[#] = existing[#]]&,
            {"PureFunction", "LLMComment", "SequenceClassification", "VerifiedQ"}
          ];
        ];
      ];
    ];
    
    writeFormattedData[outFile, data];
    
    (* Progress *)
    If[Mod[$stats["Parsed"] + $stats["Failed"], 10000] === 0,
      Print["  Progress: ", $stats["Parsed"] + $stats["Failed"], "/", $stats["Total"],
        " (", $stats["Failed"], " failed)"];
    ];
  ],
  {file, $seqFiles}
];

(* Print summary *)
Print["\n=== Build Complete ==="];
Print["  Total files:  ", $stats["Total"]];
Print["  Parsed:       ", $stats["Parsed"]];
Print["  Failed:       ", $stats["Failed"]];
Print["  Has WL code:  ", $stats["HasWLCode"], " (", 
  NumberForm[100. $stats["HasWLCode"] / $stats["Parsed"], {4, 1}], "%)"];
Print["  Has formulae: ", $stats["HasFormula"], " (",
  NumberForm[100. $stats["HasFormula"] / $stats["Parsed"], {4, 1}], "%)"];
Print["  Has PARI:     ", $stats["HasPARI"], " (",
  NumberForm[100. $stats["HasPARI"] / $stats["Parsed"], {4, 1}], "%)"];
Print["  Has Maple:    ", $stats["HasMaple"], " (",
  NumberForm[100. $stats["HasMaple"] / $stats["Parsed"], {4, 1}], "%)"];

Print["\n--- WL Code Classifications ---"];
KeyValueMap[Print["  ", #1, ": ", #2]&, ReverseSort[$stats["CodeClassifications"]]];

Print["\n--- Top Languages (other) ---"];
KeyValueMap[Print["  ", #1, ": ", #2]&, Take[ReverseSort[$stats["Languages"]], UpTo[20]]];

Print["\n--- Top Keywords ---"];
KeyValueMap[Print["  ", #1, ": ", #2]&, Take[ReverseSort[$stats["Keywords"]], UpTo[20]]];

(* Save stats *)
Put[$stats, FileNameJoin[{$outDir, "build_stats.wl"}]];
Print["\nStats saved to ", FileNameJoin[{$outDir, "build_stats.wl"}]];

If[$stats["Failed"] > 0,
  Print["\nFailed files:"];
  Scan[Print["  ", #]&, Take[$stats["FailedFiles"], UpTo[20]]];
];
