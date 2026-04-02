(* Reparse all .wl files: update FormerIDs, Revision, LastModified from .seq *)
(* Uses Get + proper formatting for correct output *)

$rootDir = DirectoryName[DirectoryName[$InputFileName]];
Get[FileNameJoin[{$rootDir, "Kernel", "OEISParser.wl"}]];

$dataDir = FileNameJoin[{$rootDir, "Data"}];
$seqDir = FileNameJoin[{$rootDir, "vendor", "oeisdata", "seq"}];

(* Enrichment fields to preserve — never overwrite these *)
$enrichFields = {"PureFunction", "LLMComment", "SequenceClassification", "VerifiedQ"};

(* Fields to update from fresh parse *)
$updateFields = {"FormerIDs", "Revision", "LastModified"};

(* Same formatter as BuildData.wl *)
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

(* Parse just the %I line from a .seq file *)
parseILine[seqFile_String] := Module[{lines, iLine, text, revMatch, revision, lastModified, formerIDs, revPos},
  lines = ReadList[seqFile, String, 1];
  If[lines === {} || lines === $Failed, Return[$Failed]];
  iLine = First[lines];
  text = StringReplace[iLine, RegularExpression["^%I\\s+A\\d+\\s*"] -> ""];
  text = StringTrim[text];
  If[text === "", Return[<|"FormerIDs" -> {}, "Revision" -> Missing["NotAvailable"], "LastModified" -> Missing["NotAvailable"]|>]];
  
  revision = Missing["NotAvailable"];
  lastModified = Missing["NotAvailable"];
  formerIDs = {};
  
  revMatch = StringCases[text, RegularExpression["#(\\d+)"] :> "$1"];
  If[revMatch =!= {},
    revision = ToExpression[First[revMatch]];
    revPos = First[StringPosition[text, "#" <> First[revMatch]], None];
    If[revPos =!= None,
      With[{before = StringTrim[StringTake[text, revPos[[1]] - 1]]},
        If[before =!= "",
          formerIDs = Select[StringTrim /@ StringSplit[before, {" ", ","}],
            StringMatchQ[#, ("M" | "N") ~~ DigitCharacter ..] &];
        ];
      ];
      With[{after = StringTrim[StringDrop[text, revPos[[2]]]]},
        If[after =!= "", lastModified = after];
      ];
    ];
    ,
    formerIDs = Select[StringTrim /@ StringSplit[text, {" ", ","}],
      StringMatchQ[#, ("M" | "N") ~~ DigitCharacter ..] &];
  ];
  <|"FormerIDs" -> formerIDs, "Revision" -> revision, "LastModified" -> lastModified|>
];

(* Main *)
wlFiles = Sort[FileNames["A*.wl", FileNames["A*", $dataDir]]];
total = Length[wlFiles];
Print["Found ", total, " .wl files to update"];
Print["Starting at ", DateString[]];

updated = 0; skipped = 0; errors = 0;

Do[
  Module[{id, seqFile, existing, idInfo},
    id = FileBaseName[f];
    seqFile = FileNameJoin[{$seqDir, StringTake[id, 4], id <> ".seq"}];
    
    If[!FileExistsQ[seqFile], skipped++; Continue[]];
    
    (* Parse %I line *)
    idInfo = Quiet[parseILine[seqFile]];
    If[!AssociationQ[idInfo], errors++; Continue[]];
    
    (* Load existing .wl *)
    existing = Quiet[Get[f]];
    If[!AssociationQ[existing],
      errors++;
      Continue[]
    ];
    
    (* Remove old broken FormerIDs entries, update with fresh parse *)
    existing["FormerIDs"] = idInfo["FormerIDs"];
    existing["Revision"] = idInfo["Revision"];
    existing["LastModified"] = idInfo["LastModified"];
    
    (* Write back with clean formatting *)
    writeFormattedData[f, existing];
    updated++;
    
    If[Mod[updated, 10000] == 0,
      Print["  Progress: ", updated, "/", total, "  (", DateString[], ")"];
    ];
  ],
  {f, wlFiles}
];

Print["\nDone at ", DateString[]];
Print["Updated: ", updated, "  Skipped: ", skipped, "  Errors: ", errors];
