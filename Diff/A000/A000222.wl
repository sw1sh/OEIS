<|
 "PureFunction" -> Function[n, If[n < 2, 0, Sum[(-1)^(k - (n - 2))*Binomial[k, n - 2]*Binomial[2*n - k, k]*(n - k)!, {k, n - 2, n}]]],
 "LLMComment" -> "Coefficients of ménage hit polynomials; translated from the Java menageHitPolynomial(n).coeff(2) code.",
 "SequenceClassification" -> "Combinatorial"
|>