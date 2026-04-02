<|
 "PureFunction" -> Function[n, If[n == 0, 1, Sum[If[OddQ[d], EulerPhi[d]*2^(n/d), 0], {d, Divisors[n]}]/(2*n)]],
 "LLMComment" -> "Computes the number of distinct output sequences from an n-stage shift register with complement feedback using a divisor sum formula involving the Euler totient function.",
 "SequenceClassification" -> "NumberTheoretic"
|>