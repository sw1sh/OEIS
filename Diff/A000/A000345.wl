<|
 "PureFunction" -> Function[n, Count[Subsets[Range[n*(n + 1)], {3}, GreaterEqual], {a_, b_, c_} /; Sqrt[a] + Sqrt[b] + Sqrt[c] <= n]],
 "LLMComment" -> "Number of partitions into non-integral powers; translated from the Java implementation by counting triples 1 <= a <= b <= c <= n(n+1) with Sqrt[a]+Sqrt[b]+Sqrt[c] <= n.",
 "SequenceClassification" -> "Combinatorial"
|>