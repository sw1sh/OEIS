<|
 "PureFunction" -> Function[n, n!*(n + 1 + 2*Sum[1/k, {k, 1, n}])],
 "LLMComment" -> "Computes a(n) = n! * (n + 1 + 2*HarmonicNumber(n)) using the closed-form formula directly with a sum of reciprocals.",
 "SequenceClassification" -> "Combinatorial"
|>