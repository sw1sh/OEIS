<|
 "PureFunction" -> Function[n, Which[n == 0, 1, n == 1, 1, n == 2, 2, n == 3, 6, n == 4, 24, True, ({8, 12, 4, 0} . MatrixPower[Table[Which[i == j - 1, 1, j == 1, {2, 0, 0, -1}[[i]], True, 0], {i, 1, 4}, {j, 1, 4}], n])[[3]]]],
 "LLMComment" -> "Counts restricted permutations with special small-case values and a matrix power recurrence for n>=5",
 "SequenceClassification" -> "Combinatorial"
|>