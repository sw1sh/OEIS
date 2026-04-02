<|
 "PureFunction" -> Function[n, If[n == 0, 1, Round[4^n*(EulerE[n, 1/2] + EulerE[n, 1])*(-1)^((n^2 - n)/2)]]],
 "LLMComment" -> "Coefficients of the e.g.f. tan(x+Pi/4), computed via Euler polynomials evaluated at 1/2 and 1 with a sign factor.",
 "SequenceClassification" -> "Analytic"
|>