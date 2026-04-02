<|
 "PureFunction" -> Function[n, Module[{T}, T[m_, 0] := KroneckerDelta[m, 0]; T[m_, k_] := T[m, k] = T[m, k - 1] + T[m - 1, m - k]; T[2*n, n]]],
 "LLMComment" -> "Computes the median Euler numbers (middle of Arnold's shuttle triangle) as T[2n,n] where T[n,k] = T[n,k-1] + T[n-1,n-k] with T[n,0] = KroneckerDelta[n,0], using memoized recursion.",
 "SequenceClassification" -> "Combinatorial"
|>