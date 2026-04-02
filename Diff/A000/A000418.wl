<|
 "PureFunction" -> Function[n, Module[{b}, b[n_, i_, k_] := b[n, i, k] = If[n == 0, 1, If[i < 1 || k < 1, 0, Sum[Binomial[b[i - 1, i - 1, k - 1] + j - 1, j]*b[n - i*j, i - 1, k], {j, 0, n/i}]]]; b[n - 1, n - 1, 7] - b[n - 1, n - 1, 6]]],
 "LLMComment" -> "Counts rooted trees on n nodes with height exactly 7, computed as the difference between height-at-most-7 and height-at-most-6 rooted tree counts using a memoized recursive partition function.",
 "SequenceClassification" -> "Combinatorial"
|>