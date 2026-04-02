<|
 "PureFunction" -> Function[n, SeriesCoefficient[Product[1/(1 - x^m)^3, {m, 1, n + 1}], {x, 0, n}]],
 "LLMComment" -> "Counts partitions of n into parts of 3 kinds (triple the usual partition count); computed via series coefficient of the generating function Product 1/(1-x^m)^3.",
 "SequenceClassification" -> "Combinatorial"
|>