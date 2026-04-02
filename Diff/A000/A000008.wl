<|
 "PureFunction" -> Function[n, SeriesCoefficient[1/((1 - x)*(1 - x^2)*(1 - x^5)*(1 - x^10)), {x, 0, n}]],
 "LLMComment" -> "Computes the number of ways to make change for n cents using denominations 1, 2, 5, and 10 using the coefficient of the generating function.",
 "SequenceClassification" -> "Combinatorial"
|>