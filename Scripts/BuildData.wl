(* ::Script:: *)
(* BuildData.wl — Batch parse .seq files and write per-sequence .wl data files *)
(* Usage: wolframscript -f Scripts/BuildData.wl [seqDir] [outDir] [batchSize] [--export-diff] [--apply-diff] *)
(*                                                                                                            *)
(*   --export-diff   Extract enrichment fields (PureFunction, LLMComment, etc.) from existing Data/           *)
(*                   files and store as plain Associations in Diff/.                                          *)
(*   --apply-diff    After building raw data, merge stored enrichment fields from Diff/ into the result.      *)

$rootDir = DirectoryName[DirectoryName[$InputFileName]];

(* Load parser *)
Get[FileNameJoin[{$rootDir, "Kernel", "OEISParser.wl"}]];

(* Parse arguments: positional + flags *)
$args = Rest[$ScriptCommandLine];
$flags = Select[$args, StringStartsQ[#, "--"] &];
$positional = Select[$args, !StringStartsQ[#, "--"] &];

$seqDir = If[Length[$positional] >= 1, $positional[[1]],
  FileNameJoin[{$rootDir, "vendor", "oeisdata", "seq"}]];
$outDir = If[Length[$positional] >= 2, $positional[[2]],
  FileNameJoin[{$rootDir, "Data"}]];
$batchSize = If[Length[$positional] >= 3, ToExpression[$positional[[3]]], All];

$exportDiff = MemberQ[$flags, "--export-diff"];
$applyDiff = MemberQ[$flags, "--apply-diff"];
$diffDir = FileNameJoin[{$rootDir, "Diff"}];

(* Formatted file writer: split at every Association key *)
writeFormattedData[file_String, data_Association] :=
  Module[{str, nl},
    nl = FromCharacterCode[10];
    str = ToString[data, InputForm];
    str = StringReplace[str, "<|" -> "<|" <> nl <> " "];
    str = StringReplace[str, "|>" -> nl <> "|>"];
    str = StringReplace[str,
      RegularExpression[",\\s*(\"[A-Z]\\w*\"\\s*->)"] :> "," <> nl <> " $1"
    ];
    Export[file, str, "Text"];
  ];

(* Enrichment fields stored in Diff/ *)
$enrichmentKeys = {"PureFunction", "LLMComment", "SequenceClassification", "VerifiedQ"};

Print["OEIS BuildData"];
Print["  Source: ", $seqDir];
Print["  Output: ", $outDir];
If[$exportDiff, Print["  Mode:   --export-diff (saving enrichment to ", $diffDir, ")"]];
If[$applyDiff, Print["  Mode:   --apply-diff (merging enrichment from ", $diffDir, ")"]];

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
  "DiffsExported" -> 0,
  "DiffsApplied" -> 0,
  "Keywords" -> <||>,
  "Languages" -> <||>,
  "FailedFiles" -> {},
  "CodeClassifications" -> <||>
|>;

(* Process each file *)
Do[
  Module[{data, outSubDir, outFile, id},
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

    (* Classify WL code using structured parser *)
    If[data["MathematicaCode"] =!= {},
      data["FormattedWLCode"] = OEIS`OEISParser`ParseFormattedWLCode[data["MathematicaCode"]];
      Scan[(
        $stats["CodeClassifications"][#] = Lookup[$stats["CodeClassifications"], #, 0] + 1;
      )&, Keys[data["FormattedWLCode"]]];
      ,
      data["FormattedWLCode"] = <||>;
    ];

    (* Output paths *)
    outSubDir = FileNameJoin[{$outDir, StringTake[id, 4]}];
    If[!DirectoryQ[outSubDir], CreateDirectory[outSubDir]];
    outFile = FileNameJoin[{outSubDir, id <> ".wl"}];

    (* --- Export diff mode ------------------------------------------------ *)
    (* Extract enrichment fields from existing Data/ file and store in Diff/ *)
    If[$exportDiff && FileExistsQ[outFile],
      Module[{existing, enrichment, diffSubDir, diffFile},
        existing = Quiet[Get[outFile]];
        If[AssociationQ[existing],
          enrichment = KeyTake[existing, $enrichmentKeys];
          If[Length[enrichment] > 0,
            diffSubDir = FileNameJoin[{$diffDir, StringTake[id, 4]}];
            If[!DirectoryQ[diffSubDir], CreateDirectory[diffSubDir, CreateIntermediateDirectories -> True]];
            diffFile = FileNameJoin[{diffSubDir, id <> ".wl"}];
            writeFormattedData[diffFile, enrichment];
            $stats["DiffsExported"]++;
          ];
        ];
      ];
    ];

    (* --- Apply diff mode ------------------------------------------------ *)
    (* Merge stored enrichment fields into the raw-built data, then write.  *)
    If[$applyDiff,
      Module[{diffFile, enrichment},
        diffFile = FileNameJoin[{$diffDir, StringTake[id, 4], id <> ".wl"}];
        If[FileExistsQ[diffFile],
          enrichment = Quiet[Get[diffFile]];
          If[AssociationQ[enrichment],
            data = Join[data, enrichment];
            $stats["DiffsApplied"]++;
          ];
        ];
      ];
    ];

    (* --- Default: preserve enrichment inline ----------------------------- *)
    If[!$applyDiff && FileExistsQ[outFile],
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

If[$exportDiff, Print["\n  Diffs exported: ", $stats["DiffsExported"]]];
If[$applyDiff, Print["\n  Diffs applied:  ", $stats["DiffsApplied"]]];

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
