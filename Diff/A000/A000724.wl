<|
 "PureFunction" -> Function[n, ((2^n)! + (2^n - 1)*(2^(n - 1))!*2^2^(n - 1)*(n!*Sum[(2^(n - 2*k) - 1)/((n - 2*k)!*k!), {k, 0, Floor[(n - 1)/2]}]))/(n!*2^(2*n))],
 "LLMComment" -> "Counts invertible Boolean functions of n variables using a closed-form formula involving factorials and a double-sum correction term.",
 "SequenceClassification" -> "Combinatorial"
|>