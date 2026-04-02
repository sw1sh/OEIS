<|
 "PureFunction" -> Function[n, Module[{m = n/2^IntegerExponent[n, 2]}, If[m == 1, 1, Sum[EulerPhi[d]/MultiplicativeOrder[2, d], {d, Divisors[m]}]]]],
 "LLMComment" -> "Counts cycles under the doubling map mod n by summing Euler's phi(d)/ord(2,d) over divisors of n with all factors of 2 removed.",
 "SequenceClassification" -> "NumberTheoretic"
|>