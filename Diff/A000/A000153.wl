<|
 "PureFunction" -> Function[n, If[n == 0, 0, If[n == 1, 1, Module[{a}, a[0] = 0; a[1] = 1; a[k_] := a[k] = k*a[k - 1] + (k - 2)*a[k - 2]; a[n]]]]],
 "LLMComment" -> "Computes a recurrence sequence defined by a(n) = n*a(n-1) + (n-2)*a(n-2) with a(0)=0, a(1)=1, using memoized recursion.",
 "SequenceClassification" -> "Recursive"
|>