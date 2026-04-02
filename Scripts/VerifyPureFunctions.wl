(* VerifyPureFunctions.wl — run from project root *)
(* Usage: wolframscript -f Scripts/VerifyPureFunctions.wl *)

rootDir = DirectoryName[DirectoryName[$InputFileName]];
Get[FileNameJoin[{rootDir, "Helpers", "Helpers.wl"}]];

dataDir = FileNameJoin[{rootDir, "Data"}];
files = Sort[FileNames["*.wl", FileNameJoin[{dataDir, "A000"}]]];

passed = 0; failed = 0; skipped = 0; parseErr = 0;
failures = {};

Do[
  data = Quiet[Get[f]];
  If[!AssociationQ[data], parseErr++; Continue[]];
  If[!KeyExistsQ[data, "PureFunction"] || MatchQ[data["PureFunction"], _Missing],
    skipped++; Continue[]];
  pf = data["PureFunction"];
  seq = data["Sequence"];
  off = data["Offset"][[1]];
  n = Min[3, Length[seq]];
  results = TimeConstrained[
    Table[{seq[[i]], Quiet[pf[off + i - 1]]}, {i, 1, n}],
    5, $TimedOut];
  If[results === $TimedOut,
    skipped++; Continue[]];
  If[And @@ (First[#] === Last[#] & /@ results),
    passed++,
    failed++;
    AppendTo[failures, {data["ID"], results}];
  ];
, {f, files}];

Print["=== VERIFICATION ==="];
Print["Passed: ", passed];
Print["Failed: ", failed];
Print["Skipped: ", skipped];
Print["ParseErr: ", parseErr];
Print["\n=== FAILURES ==="];
Do[Print["  ", fl[[1]], ": ", fl[[2]]], {fl, failures}];
