<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := Prime[m + 1]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of primes, computed via the triangular recurrence t[n,0]=Prime[n+1], t[n,k]=t[n,k-1]+t[n-1,n-k], returning t[n,n].",
 "SequenceClassification" -> "Recursive"
|>