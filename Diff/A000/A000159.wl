<|
 "PureFunction" -> Function[n, SeriesCoefficient[Sum[Binomial[2*n - k, k]*(2*n)*((n - k)!/(2*n - k))*(x - 1)^k, {k, 0, n}], {x, 0, 3}]],
 "LLMComment" -> "Coefficient of x^3 in the menage hit polynomial; translated from the Java implementation menageHitPolynomial(n).coeff(3).",
 "SequenceClassification" -> "Combinatorial"
|>