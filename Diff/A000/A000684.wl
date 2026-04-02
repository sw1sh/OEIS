<|
 "PureFunction" -> Function[n, SeriesCoefficient[Sum[x^k/(1 - 2^k*x)^k, {k, 1, n + 5}], {x, 0, n}]],
 "LLMComment" -> "Counts colored labeled n-node graphs with 2 interchangeable colors; computed via the generating function Sum x^k/(1-2^k x)^k by extracting the coefficient of x^n.",
 "SequenceClassification" -> "Combinatorial"
|>