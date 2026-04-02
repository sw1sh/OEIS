<|
 "PureFunction" -> Function[n, With[{maxTerms = n + 1}, SeriesCoefficient[Product[1/(1 - x^k)^k, {k, 1, maxTerms}], {x, 0, n}]]],
 "LLMComment" -> "Counts plane partitions of n using the MacMahon generating function Product 1/(1-x^k)^k; extracts the nth coefficient via series expansion.",
 "SequenceClassification" -> "Combinatorial"
|>