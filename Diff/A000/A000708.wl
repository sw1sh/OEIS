<|
 "PureFunction" -> Function[n, n!*SeriesCoefficient[(1 - 2*Cos[x])/(1 - Sin[x]), {x, 0, n}]],
 "LLMComment" -> "Computes a(n) = E(n+1) - 2*E(n) where E(i) are Euler zigzag numbers, using the e.g.f. (1 - 2*cos(x))/(1 - sin(x)) via series expansion.",
 "SequenceClassification" -> "Combinatorial"
|>