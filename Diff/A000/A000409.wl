<|
 "PureFunction" -> Function[n, -Sum[StirlingS1[n + 1, k + 1]*Binomial[2^k - 1, n], {k, 0, n - 1}]],
 "LLMComment" -> "Counts singular n x n (0,1)-matrices with distinct nonzero rows but at least one repeated or zero column, computed via a sum involving Stirling numbers of the first kind and binomial coefficients.",
 "SequenceClassification" -> "Combinatorial"
|>