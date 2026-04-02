<|
 "PureFunction" -> Function[n, n^4*Times @@ ((1 - 1/#1^2)*(1 - 1/#1) & ) /@ Select[Prime /@ Range[PrimePi[n]], Mod[n, #1] == 0 & ]],
 "LLMComment" -> "Counts invertible 2x2 matrices mod n using the formula n^4 times a product over primes p dividing n of (1-1/p^2)(1-1/p).",
 "SequenceClassification" -> "NumberTheoretic"
|>