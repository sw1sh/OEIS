<|
 "PureFunction" -> Function[n, (PartitionsP[n] - SeriesCoefficient[Product[1 + x^k, {k, 1, n, 2}], {x, 0, n}])/2],
 "LLMComment" -> "Computes half the number of non-self-conjugate partitions of n as (PartitionsP[n] - number of partitions into distinct odd parts) / 2",
 "SequenceClassification" -> "Combinatorial"
|>