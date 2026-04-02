<|
 "PureFunction" -> Function[n, If[n == 1, 1, n^2*Times @@ (1 + 1/#1 & ) /@ FactorInteger[n][[All,1]]]],
 "LLMComment" -> "a(n) = n^2 * Product(1 + 1/p) over primes p|n. Multiplicative function.",
 "SequenceClassification" -> "NumberTheoretic"
|>