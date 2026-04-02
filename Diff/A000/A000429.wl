<|
 "PureFunction" -> Function[n, Module[{b}, b[n_, i_, k_] := b[n, i, k] = If[n == 0, 1, If[i < 1 || k < 1, 0, Sum[Binomial[b[i - 1, i - 1, k - 1] + j - 1, j]*b[n - i*j, i - 1, k], {j, 0, n/i}]]]; b[n - 1, n - 1, 8] - b[n - 1, n - 1, 7]]],
 "LLMComment" -> "Counts n-node rooted trees of height exactly 8, computed as the difference between rooted trees of height at most 8 and height at most 7 using a memoized recursive partition function.",
 "SequenceClassification" -> "Combinatorial"
|>