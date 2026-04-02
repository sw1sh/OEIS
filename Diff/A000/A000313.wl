<|
 "PureFunction" -> Function[n, ((n - 2)*((n - 1)!/6))*Sum[(-1)^k/k!, {k, 0, n - 2}]],
 "LLMComment" -> "Counts permutations of length n with exactly 3 consecutive ascending pairs, using the closed-form formula involving subfactorials and a partial exponential sum.",
 "SequenceClassification" -> "Combinatorial"
|>