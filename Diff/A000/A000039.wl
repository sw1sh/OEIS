<|
 "PureFunction" -> Function[n, SeriesCoefficient[Sum[q^k^2/QPochhammer[-q, q, k]^2, {k, 0, Floor[Sqrt[2*n]]}], {q, 0, 2*n}]],
 "LLMComment" -> "Coefficients of a mock theta function. Uses q-Pochhammer symbol and series expansion.",
 "SequenceClassification" -> "NumberTheoretic"
|>