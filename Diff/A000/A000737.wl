<|
 "PureFunction" -> Function[n, With[{terms = CoefficientList[Series[(1 + x)*(Tan[x] + 1/Cos[x])*E^x, {x, 0, n + 1}], x]*Range[0, n + 1]!}, terms[[n + 1]]]],
 "LLMComment" -> "Boustrophedon transform of natural numbers, computed via coefficient extraction from the e.g.f. (1+x)(tan x + sec x)exp(x).",
 "SequenceClassification" -> "Combinatorial"
|>