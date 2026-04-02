<|
 "PureFunction" -> Function[n, SeriesCoefficient[Sum[q^k^2/Product[1 + q^j, {j, 1, k}]^2, {k, 0, Floor[Sqrt[n]]}], {q, 0, n}]],
 "LLMComment" -> "Coefficients of Ramanujan's 3rd-order mock theta function f(q). Equal to number of partitions of n with even rank minus those with odd rank.",
 "SequenceClassification" -> "Combinatorial"
|>