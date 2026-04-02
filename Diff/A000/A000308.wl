<|
 "PureFunction" -> Function[n, Module[{a = {1, 2, 3}}, Do[AppendTo[a, a[[-1]]*a[[-2]]*a[[-3]]], {n - 3}]; a[[n]]]],
 "LLMComment" -> "Computes the tribonacci-like product recurrence a(n)=a(n-1)*a(n-2)*a(n-3) with seeds 1,2,3 using iterative accumulation of the sequence.",
 "SequenceClassification" -> "Recursive"
|>