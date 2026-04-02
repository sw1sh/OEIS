<|
 "PureFunction" -> Function[n, n!*SeriesCoefficient[Exp[x*Exp[x]], {x, 0, n}]],
 "LLMComment" -> "E.g.f. exp(x*exp(x)). a(n) = n! * [x^n] exp(x*exp(x)).",
 "SequenceClassification" -> "Analytic"
|>