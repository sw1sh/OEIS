<|
 "PureFunction" -> Function[n, (1/3)*Sum[2^((i - j)*j + i*(n - i))*Binomial[n, i]*Binomial[i, j], {i, 0, n}, {j, 0, i}]],
 "LLMComment" -> "Counts one-third of the number of 3-colored labeled graphs on n nodes, computed via a double sum over binomial coefficients weighted by powers of 2.",
 "SequenceClassification" -> "Combinatorial"
|>