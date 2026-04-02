<|
 "PureFunction" -> Function[n, SeriesCoefficient[Product[1 + x^k, {k, 1, n + 1, 2}], {x, 0, n}]],
 "LLMComment" -> "Counts partitions of n into distinct odd parts (equivalently, self-conjugate partitions); computed via series coefficient of the generating product over odd integers.",
 "SequenceClassification" -> "Combinatorial"
|>