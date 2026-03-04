(* FindGaps.wl — run from project root *)
(* Usage: wolframscript -f Scripts/FindGaps.wl *)

dataDir = FileNameJoin[{Directory[], "Data"}];
files = Sort[FileNames["*.wl", FileNameJoin[{dataDir, "A000"}]]];

noCode = {};
missingPF = {};
hasPF = {};
noEnrich = {};

Do[
  data = Quiet[Get[f]];
  If[!AssociationQ[data], Continue[]];
  id = data["ID"];
  
  If[!KeyExistsQ[data, "SequenceClassification"],
    AppendTo[noEnrich, id]; Continue[]
  ];
  
  If[!KeyExistsQ[data, "PureFunction"] || MatchQ[data["PureFunction"], _Missing],
    AppendTo[missingPF, id -> data["Name"]];
    Continue[]
  ];
  
  AppendTo[hasPF, id];
, {f, files}];

Print["=== ENRICHMENT GAPS ==="];
Print["Has PureFunction: ", Length[hasPF]];
Print["Missing PureFunction: ", Length[missingPF]];
Print["No enrichment at all: ", Length[noEnrich]];
Print["\n=== Missing PureFunction sequences ==="];
Do[
  Print["  ", m[[1]], ": ", StringTake[m[[2]], UpTo[80]]];
, {m, missingPF}];
