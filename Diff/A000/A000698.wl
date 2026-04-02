<|
 "PureFunction" -> Function[n, Module[{a}, a[0] = 1; a[k_] := a[k] = (2*k - 1)!! - Sum[a[k - j]*(2*j - 1)!!, {j, 1, k - 1}]; a[n]]],
 "LLMComment" -> "Counts configurations related to shellings of n-cubes; computed via the recurrence a(n) = (2n-1)!! - Sum_{k=1..n-1} (2k-1)!! * a(n-k) with a(0)=1.",
 "SequenceClassification" -> "Combinatorial"
|>