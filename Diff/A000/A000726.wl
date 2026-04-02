<|
 "PureFunction" -> Function[n, SeriesCoefficient[Product[(1 - x^(3*k))/(1 - x^k), {k, 1, n + 1}], {x, 0, n}]],
 "LLMComment" -> "Counts partitions of n with no parts divisible by 3, computed via the generating function Product[(1-x^(3k))/(1-x^k)] as a series coefficient.",
 "SequenceClassification" -> "Combinatorial"
|>