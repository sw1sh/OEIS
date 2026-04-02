<|
 "PureFunction" -> Function[n, Which[n < 4, 0, n == 4, 6, True, Last[{11, 7, 4, 2} . MatrixPower[Table[Which[i == j - 1, 1, j == 1, {2, 0, 0, -1}[[i]], True, 0], {i, 1, 4}, {j, 1, 4}], n - 2]]]],
 "LLMComment" -> "Restricted permutations; translated directly from the provided Mathematica matrix-power definition.",
 "SequenceClassification" -> "Combinatorial"
|>