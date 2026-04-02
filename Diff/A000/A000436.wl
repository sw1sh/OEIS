<|
 "PureFunction" -> Function[n, With[{nn = 2*n + 2}, Coefficient[Normal[Series[Cos[x]/Cos[3*x], {x, 0, nn}]], x, 2*n]*(2*n)!]],
 "LLMComment" -> "Generalized Euler numbers from e.g.f. cos(x)/cos(3x); extracts the (2n)-th Taylor coefficient scaled by (2n)! using series expansion.",
 "SequenceClassification" -> "Analytic"
|>