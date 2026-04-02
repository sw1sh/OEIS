<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := BellB[m]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of Bell numbers, computed via the triangular recurrence t[n,k] = t[n,k-1] + t[n-1,n-k] with t[n,0] = BellB[n], returning the diagonal t[n,n].",
 "SequenceClassification" -> "Combinatorial"
|>