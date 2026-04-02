<|
 "PureFunction" -> Function[n, Count[Tuples[Range[n*(n + 1)], 4], {a_, b_, c_, d_} /; a <= b <= c <= d && Sqrt[a] + Sqrt[b] + Sqrt[c] + Sqrt[d] <= n]],
 "LLMComment" -> "Number of partitions into non-integral powers; translated from the provided Java code by counting ordered nondecreasing quadruples 1<=a<=b<=c<=d with Sqrt[a]+Sqrt[b]+Sqrt[c]+Sqrt[d] <= n.",
 "SequenceClassification" -> "Combinatorial"
|>