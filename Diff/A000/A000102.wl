<|
 "PureFunction" -> Function[n, SeriesCoefficient[x^4/((1 - x - x^2 - x^3)*(1 - x - x^2 - x^3 - x^4)), {x, 0, n}]],
 "LLMComment" -> "Number of compositions of n with maximum part size 4, computed from the difference of generating functions for compositions with parts up to 4 and up to 3.",
 "SequenceClassification" -> "Combinatorial"
|>