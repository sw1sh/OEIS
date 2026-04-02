<|
 "PureFunction" -> Function[n, If[n == 0, 2, Module[{p = 2, q = 3}, While[True, If[q - p == 2*n, Return[p]]; p = q; q = NextPrime[q]]]]],
 "LLMComment" -> "Least prime starting a prime gap of exactly 2n; translated from the PARI/Java code (with a(0)=2 handled explicitly).",
 "SequenceClassification" -> "NumberTheoretic"
|>