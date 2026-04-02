<|
 "PureFunction" -> Function[n, SeriesCoefficient[1/((1 - x)^2*(1 - x^2)*(1 - x^5)*(1 - x^10)), {x, 0, n}]],
 "LLMComment" -> "This sequence represents the partial sums of the number of ways to make change for n cents using coins of 1, 2, 5, and 10 cents, computed using the generating function.",
 "SequenceClassification" -> "Combinatorial"
|>