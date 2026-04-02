<|
 "PureFunction" -> Function[n, If[n == 0, 0, n!*SeriesCoefficient[InverseSeries[Series[1 + 2*x - Exp[x], {x, 0, n + 1}]], n]]],
 "LLMComment" -> "Schroeder's fourth problem (series-reduced rooted trees with n labeled leaves); computed via inverse series of 1+2x-Exp[x] using the e.g.f. relation exp(A(x))=2A(x)-x+1.",
 "SequenceClassification" -> "Combinatorial"
|>