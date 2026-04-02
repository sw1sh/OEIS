<|
 "PureFunction" -> Function[n, n!*(HypergeometricPFQ[{1/2, -n}, {}, -2]/2^n)],
 "LLMComment" -> "Counts n x n matrices with nonneg integer entries and all row/column sums equal to 2; computed via a closed-form hypergeometric expression.",
 "SequenceClassification" -> "Combinatorial"
|>