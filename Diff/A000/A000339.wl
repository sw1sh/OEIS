<|
 "PureFunction" -> Function[n, Module[{a = 0, x1, x2}, For[x1 = 1, x1 <= n^2, x1++, x2 = (n - x1^(1/2))^2; If[Floor[x2] >= x1, a = a + Floor[x2 - x1 + 1]]]; a]],
 "LLMComment" -> "Counts partitions of n into two non-integral powers (x1^(1/2) + x2^(1/2) = n where x1, x2 are not perfect squares); uses direct enumeration over valid integer pairs.",
 "SequenceClassification" -> "Combinatorial"
|>