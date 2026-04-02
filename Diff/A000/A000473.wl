<|
 "PureFunction" -> Function[n, SeriesCoefficient[x^3*(1 - Sqrt[1 - 4*x])*((17 + 16*x - (10 + 4*x)*Sqrt[1 - 4*x])/(1 - 4*x)^(11/2)), {x, 0, n}]],
 "LLMComment" -> "Counts genus-0 rooted maps with 5 faces and n vertices; computed via coefficient extraction from the generating function involving sqrt(1-4x) factors.",
 "SequenceClassification" -> "Combinatorial"
|>