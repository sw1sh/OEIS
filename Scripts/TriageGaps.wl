(* Triage Missing PF sequences: check if they have MathematicaCode *)
(* Usage: wolframscript -f Scripts/TriageGaps.wl *)

dataDir = FileNameJoin[{Directory[], "Data"}];
files = Sort[FileNames["*.wl", FileNameJoin[{dataDir, "A000"}]]];

withCode = {};
noCode = {};
erroneous = {};

Do[
  data = Quiet[Get[f]];
  If[!AssociationQ[data], Continue[]];
  
  (* Only look at enriched sequences with Missing PureFunction *)
  If[!KeyExistsQ[data, "SequenceClassification"], Continue[]];
  If[KeyExistsQ[data, "PureFunction"] && !MatchQ[data["PureFunction"], _Missing], Continue[]];
  
  id = data["ID"];
  name = data["Name"];
  code = Lookup[data, "MathematicaCode", ""];
  comment = Lookup[data, "LLMComment", ""];
  
  (* Check if erroneous *)
  If[StringContainsQ[name, "Erroneous", IgnoreCase -> True],
    AppendTo[erroneous, id -> name]; Continue[]
  ];
  
  If[StringQ[code] && StringLength[code] > 10 && !StringContainsQ[code, "Clark Kimberling"],
    AppendTo[withCode, id -> {StringTake[name, UpTo[60]], StringTake[code, UpTo[80]]}],
    AppendTo[noCode, id -> {StringTake[name, UpTo[60]], comment}]
  ];
, {f, files}];

Print["=== TRIAGE ==="];
Print["Have MathematicaCode: ", Length[withCode]];
Print["No usable code: ", Length[noCode]];
Print["Erroneous: ", Length[erroneous]];

Print["\n=== WITH CODE (easy targets) ==="];
Do[Print["  ", w[[1]], ": ", w[[2, 1]], "\n    Code: ", w[[2, 2]]], {w, withCode}];

Print["\n=== NO CODE (need research) ==="];
Do[Print["  ", w[[1]], ": ", w[[2, 1]], "\n    Comment: ", w[[2, 2]]], {w, noCode}];

Print["\n=== ERRONEOUS (skip) ==="];
Do[Print["  ", w[[1]], ": ", w[[2]]], {w, erroneous}];
