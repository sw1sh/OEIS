<|
 "PureFunction" -> Function[n, Sum[MoebiusMu[n/d]*(d - 2)*((d - 1)/2), {d, Divisors[n]}]],
 "LLMComment" -> "Counts compositions of n into 3 ordered relatively prime parts using the Mobius transform of triangular numbers T(n-2) = (n-2)(n-1)/2.",
 "SequenceClassification" -> "NumberTheoretic"
|>