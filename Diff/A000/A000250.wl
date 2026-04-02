<|
 "PureFunction" -> Function[n, Module[{permcount, edges, s}, permcount[v_] := Module[{m = 1, sk = 0, k = 0, t}, For[i = 1, i <= Length[v], i++, t = v[[i]]; k = If[i > 1 && t == v[[i - 1]], k + 1, 1]; m *= t*k; sk += t]; sk!/m]; edges[v_] := Sum[Sum[GCD[v[[i]], v[[j]]], {j, 1, i - 1}], {i, 2, Length[v]}] + Sum[Quotient[v[[i]], 2] + 1, {i, 1, Length[v]}]; s = 0; Do[s += permcount[p]*2^edges[p], {p, IntegerPartitions[n]}]; s/(2*n!)]],
 "LLMComment" -> "Counts symmetric reflexive relations on n nodes using Burnside's lemma over integer partitions, summing permcount times 2^edges divided by 2*n!.",
 "SequenceClassification" -> "Combinatorial"
|>