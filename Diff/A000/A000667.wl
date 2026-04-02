<|
 "PureFunction" -> Function[n, Module[{t}, t[_, 0] = 1; t[nn_, k_] := t[nn, k] = t[nn, k - 1] + t[nn - 1, nn - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of the all-1's sequence, computed via the standard boustrophedon triangle recurrence t[n,k] = t[n,k-1] + t[n-1,n-k] with t[n,0]=1, returning t[n,n].",
 "SequenceClassification" -> "Combinatorial"
|>