<|
 "PureFunction" -> Function[n, Sort[Join[Prime[Range[PrimePi[Prime[n]^2]]], Prime[Range[PrimePi[Prime[n]]]]^2]][[n]]],
 "LLMComment" -> "Returns the n-th element of the sorted union of primes and squares of primes, computed by merging both sets up to a sufficient bound and sorting.",
 "SequenceClassification" -> "NumberTheoretic"
|>