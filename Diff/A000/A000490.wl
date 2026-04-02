<|
 "PureFunction" -> Function[n, With[{E2n = (-1)^n*Sum[(-1)^k*Binomial[2*n, k]*((n - k)^(2*n)/2^(2*n - 1)), {k, 0, n}]}, Round[(2*n)!*SeriesCoefficient[Sec[4*x], {x, 0, 2*n}]]]],
 "LLMComment" -> "Generalized Euler numbers c(4,n) = A000364(n)*16^n, computed as (2n)! times the coefficient of x^(2n) in sec(4x); the PureFunction uses SeriesCoefficient on Sec[4x].",
 "SequenceClassification" -> "Combinatorial"
|>