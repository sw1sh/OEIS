<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := (m + 1)^2; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of the squares (n+1)^2, computed via the triangular recurrence t[n,0]=(n+1)^2, t[n,k]=t[n,k-1]+t[n-1,n-k], with a(n)=t[n,n].",
 "SequenceClassification" -> "Combinatorial"
|>