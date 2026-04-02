<|
 "PureFunction" -> Function[n, (-2^(-1))^(n - 2)*Sum[Binomial[n, k]*(1 - 2^(n + k + 1))*BernoulliB[n + k + 1], {k, 0, n}]],
 "LLMComment" -> "Computes Genocchi numbers of the second kind divided by 2^(n-1), using a closed-form sum involving Bernoulli numbers and binomial coefficients.",
 "SequenceClassification" -> "NumberTheoretic"
|>