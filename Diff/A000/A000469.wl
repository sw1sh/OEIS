<|
 "PureFunction" -> Function[n, If[n == 1, 1, Select[Range[2, 10*n],  !PrimeQ[#1] && SquareFreeQ[#1] & ][[n - 1]]]],
 "LLMComment" -> "1 together with products of 2 or more distinct primes; translated from Mathematica code Select[Range[200], !PrimeQ[#] && PrimeOmega[#] == PrimeNu[#] &].",
 "SequenceClassification" -> "NumberTheoretic"
|>