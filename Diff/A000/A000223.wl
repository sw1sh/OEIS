<|
 "PureFunction" -> Function[n, Module[{nmax = 30000, vals, rec = 0}, vals = Reap[Do[With[{pn = Sum[SquaresR[3, k], {k, 0, m}] - Round[(4/3)*Pi*m^(3/2)]}, If[Abs[pn] > rec, rec = Abs[pn]; Sow[pn]]], {m, 1, nmax}]][[2,1]]; If[1 <= n <= Length[vals], vals[[n]], Missing["NotAvailable"]]]],
 "LLMComment" -> "Record values of the lattice-point discrepancy P(n) for sums of three squares; translated directly from the provided Mathematica code defining A000223.",
 "SequenceClassification" -> "Combinatorial"
|>