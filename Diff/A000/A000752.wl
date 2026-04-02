<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := 2^m; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of powers of 2, computed via the triangle recurrence t[n,0]=2^n, t[n,k]=t[n,k-1]+t[n-1,n-k], returning t[n,n].",
 "SequenceClassification" -> "Combinatorial"
|>