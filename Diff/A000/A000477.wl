<|
 "PureFunction" -> Function[n, (n^2/24 - n^3/6)*DivisorSigma[1, n] + (n^2/8)*DivisorSigma[3, n]],
 "LLMComment" -> "Computes a(n) = Sum_{k=1..n-1} k^2*sigma(k)*sigma(n-k) using the closed form involving DivisorSigma[1,n] and DivisorSigma[3,n] derived by Oudra.",
 "SequenceClassification" -> "NumberTheoretic"
|>