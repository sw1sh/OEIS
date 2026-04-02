<|
 "PureFunction" -> Function[n, Module[{a}, a[0] = 1; a[1] = 0; a[2] = 1; a[k_] := a[k] = k*(2*k - 1)*a[k - 1] + 2*k*(k - 1)*a[k - 2] - (2*k - 1); a[n]]],
 "LLMComment" -> "Counts multiset permutations of {1,1,2,2,...,n,n} with no fixed points, computed via the recurrence a(n) = n*(2n-1)*a(n-1) + 2n*(n-1)*a(n-2) - (2n-1) with a(0)=1, a(1)=0, a(2)=1.",
 "SequenceClassification" -> "Combinatorial"
|>