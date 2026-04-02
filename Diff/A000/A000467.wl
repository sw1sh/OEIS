<|
 "PureFunction" -> Function[n, Module[{b}, b[u_, o_, t_, k_] := b[u, o, t, k] = If[t == k, (u + o)!, If[Max[t, u] + o < k, 0, Sum[b[u + j - 1, o - j, t + 1, k], {j, 1, o}] + Sum[b[u - j, o + j - 1, 1, k], {j, 1, u}]]]; b[0, n, 0, 6] - b[0, n, 0, 7]]],
 "LLMComment" -> "Counts permutations of [n] where the longest increasing run has length exactly 6, computed via memoized recursion tracking up/down elements and current run length.",
 "SequenceClassification" -> "Combinatorial"
|>