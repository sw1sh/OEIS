<|
 "PureFunction" -> Function[n, Module[{t}, t[nn_, k_] := If[k <= nn, k*(Sum[(2*j - k + 1)*(j - 1)!*((3*nn - k - j)!/(j - k + 1)!/(j - k)!/(2*k - j - 1)!/(nn - j)!), {j, k, Min[nn, 2*k - 1]}]/(2*nn - k + 1)!), 0]; Sum[t[n, k], {k, 1, n}]]],
 "LLMComment" -> "Counts certain rooted planar maps using a double sum formula involving factorials, summing over internal parameters k and j.",
 "SequenceClassification" -> "Combinatorial"
|>