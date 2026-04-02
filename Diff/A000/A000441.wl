<|
 "PureFunction" -> Function[n, (n/24 - n^2/4)*DivisorSigma[1, n] + (5*(n/24))*DivisorSigma[3, n]],
 "LLMComment" -> "Computes a(n) = Sum_{k=1..n-1} k*sigma(k)*sigma(n-k) using the closed form involving sigma_1 and sigma_3 divisor functions.",
 "SequenceClassification" -> "NumberTheoretic"
|>