<|
 "PureFunction" -> Function[n, If[n == 0, 0, PrimePi[Product[Prime[k], {k, 1, n}]]]],
 "LLMComment" -> "Counts primes up to the n-th primorial (product of first n primes); uses PrimePi applied to the primorial computed via Product of primes.",
 "SequenceClassification" -> "NumberTheoretic"
|>