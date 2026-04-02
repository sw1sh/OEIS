<|
 "PureFunction" -> Function[n, Which[n == 0 || n == 1, 1, n <= 20, SeriesCoefficient[1 + ((1 - x)/(1 + x))*Sum[k*k!*(x/(1 + x)^2)^k, {k, 0, 20}], {x, 0, n}], True, LinearRecurrence[{n*(n - 1), n*(n - 1), n}, {1, 1, 0}, n + 1][[n + 1]]]],
 "LLMComment" -> "Discordant permutations; translated from the Mathematica generating-function code, with recurrence used for larger n.",
 "SequenceClassification" -> "Combinatorial"
|>