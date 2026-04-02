<|
 "PureFunction" -> Function[n, Module[{t}, t[n_, 0] := If[n == 0, 1, n^2]; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of the sequence 1,1,4,9,16,...; computed via the triangle recurrence where t[n,0]=n^2 (or 1 for n=0) and t[n,k]=t[n,k-1]+t[n-1,n-k], returning the diagonal t[n,n].",
 "SequenceClassification" -> "Combinatorial"
|>