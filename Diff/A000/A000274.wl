<|
 "PureFunction" -> Function[n, (n - 1)!*SeriesCoefficient[(x^2/2)*(Exp[-x]/(1 - x)^2), {x, 0, n - 1}]],
 "LLMComment" -> "Permutations with 2 consecutive ascending pairs. E.g.f.: x^2/2*e^(-x)/(1-x)^2. Ref: Jovovic 2003.",
 "SequenceClassification" -> "Combinatorial"
|>