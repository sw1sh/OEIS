<|
 "PureFunction" -> Function[n, If[n == 0, 1, SeriesCoefficient[Product[(1 - x^k)^(-Binomial[k, 2]), {k, 1, n}], {x, 0, n}]]],
 "LLMComment" -> "Number of unlabeled simple graphs with n edges; implemented via the stated Euler transform of A002905 (ignoring A002905(0)).",
 "SequenceClassification" -> "Combinatorial"
|>