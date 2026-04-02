<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := If[m == 0, 1, m*((m + 1)/2)]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of triangular numbers, computed via the T(n,k) triangle recurrence where T(n,0) = n*(n+1)/2 (or 1 for n=0) and T(n,k) = T(n,k-1) + T(n-1,n-k), returning the diagonal T(n,n).",
 "SequenceClassification" -> "Combinatorial"
|>