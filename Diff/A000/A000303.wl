<|
 "PureFunction" -> Function[n, Module[{b}, b[u_, o_, t_, k_] := b[u, o, t, k] = If[t == k, (u + o)!, If[Max[t, u] + o < k, 0, Sum[b[u + j - 1, o - j, t + 1, k], {j, 1, o}] + Sum[b[u - j, o + j - 1, 1, k], {j, 1, u}]]]; b[0, n, 0, 2] - b[0, n, 0, 3]]],
 "LLMComment" -> "Counts permutations of [n] whose longest increasing run has length exactly 2, computed via a memoized recursive function tracking up/down counts and current run length.",
 "SequenceClassification" -> "Combinatorial"
|>