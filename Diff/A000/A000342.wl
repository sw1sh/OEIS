<|
 "PureFunction" -> Function[n, Module[{b}, b[n_, i_, k_] := b[n, i, k] = If[n == 0, 1, If[i < 1 || k < 1, 0, Sum[Binomial[b[i - 1, i - 1, k - 1] + j - 1, j]*b[n - i*j, i - 1, k], {j, 0, Floor[n/i]}]]]; b[n - 1, n - 1, 5] - b[n - 1, n - 1, 4]]],
 "LLMComment" -> "Counts rooted trees with n nodes of height exactly 5, computed via a recursive partition-based formula using memoized b[n,i,k] that counts trees of height at most k.",
 "SequenceClassification" -> "Combinatorial"
|>