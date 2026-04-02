<|
 "PureFunction" -> Function[n, If[n < 0, 0, PartitionsP[n] + Sum[PartitionsP[k]*(SeriesCoefficient[Product[(1 - x^m)^(-m), {m, 1, n - k}], {x, 0, n - k}] - If[n - k - 1 >= 0, SeriesCoefficient[Product[(1 - x^m)^(-m), {m, 1, n - k - 1}], {x, 0, n - k - 1}], 0]), {k, 0, n - 1}]]],
 "LLMComment" -> "Number of solid (3-dimensional) partitions; translated from the Java recurrence using A002836 coefficients (plane partition differences).",
 "SequenceClassification" -> "Combinatorial"
|>