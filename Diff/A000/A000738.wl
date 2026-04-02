<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := Fibonacci[m]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of Fibonacci numbers, computed via a triangular recurrence where t[n,0]=Fibonacci[n] and t[n,k]=t[n,k-1]+t[n-1,n-k], returning t[n,n].",
 "SequenceClassification" -> "Combinatorial"
|>