<|
 "PureFunction" -> Function[n, Module[{permcount, edges, oddp}, permcount[v_] := Module[{m = 1, s = 0, k = 0, t}, For[i = 1, i <= Length[v], i++, t = v[[i]]; k = If[i > 1 && t == v[[i - 1]], k + 1, 1]; m *= t*k; s += t]; s!/m]; edges[v_] := Sum[Sum[GCD[v[[i]], v[[j]]], {j, 1, i - 1}], {i, 2, Length[v]}] + Sum[Quotient[v[[i]], 2], {i, 1, Length[v]}]; oddp[v_] := If[AllTrue[v, OddQ], 1, 0]; Sum[If[oddp[p] == 1, permcount[p]*2^edges[p], 0], {p, IntegerPartitions[n]}]/n!]],
 "LLMComment" -> "Counts unlabeled n-team round-robin tournaments using Burnside's lemma over odd-cycle permutations, summing over integer partitions with only odd parts, weighted by 2^(edges) divided by the partition symmetry factor times n!",
 "SequenceClassification" -> "Combinatorial"
|>