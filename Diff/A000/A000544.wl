<|
 "PureFunction" -> Function[n, SeriesCoefficient[Sum[k*k!*(x^2 - x + k - 1)*((-x)*((x - 1)/(x + 1)))^k, {k, 1, n + 1}]/(x - x^2 - x^3 + x^4)^2, {x, 0, n}]],
 "LLMComment" -> "Number of permutations of length n by rises; translated directly from the Mathematica generating-function coefficient code.",
 "SequenceClassification" -> "Combinatorial"
|>