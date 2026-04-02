<|
 "PureFunction" -> Function[n, Sum[Binomial[n, i]*((2*n - i)!/2^(n - i))*((-1)^(n - i)/n!), {i, 0, n}]],
 "LLMComment" -> "Computes the Bessel polynomial y_n(-1) using a closed-form binomial sum formula.",
 "SequenceClassification" -> "Analytic"
|>