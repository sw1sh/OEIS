<|
 "PureFunction" -> Function[n, Module[{a}, a[0] = 1; a[k_] := a[k] = a[Floor[k/2]] + a[k - 1]; a[n]]],
 "LLMComment" -> "Counts binary partitions (partitions of 2n into powers of 2) using the recurrence a(n) = a(n-1) + a(floor(n/2)) with memoization.",
 "SequenceClassification" -> "Combinatorial"
|>