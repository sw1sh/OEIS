<|
 "PureFunction" -> Function[n, n!*SeriesCoefficient[(1 + x*Exp[x])*((1 + Sin[x])/Cos[x]), {x, 0, n}]],
 "LLMComment" -> "Boustrophedon transform of 1,1,2,3,4,5,...; computed via the e.g.f. (1+x*exp(x))*(sec(x)+tan(x)) by extracting the n-th series coefficient and multiplying by n!.",
 "SequenceClassification" -> "Combinatorial"
|>