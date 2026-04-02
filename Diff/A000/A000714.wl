<|
 "PureFunction" -> Function[n, SeriesCoefficient[1/((1 - x)*(1 - x^2)*Product[(1 - x^k)^2, {k, 1, n}]), {x, 0, n}]],
 "LLMComment" -> "Counts partitions of n with three kinds of 1 and 2 and two kinds of 3,4,5,...; computed via series coefficient of the generating function 1/((1-x)(1-x^2)*Product[(1-x^k)^2, k>=1]).",
 "SequenceClassification" -> "Combinatorial"
|>