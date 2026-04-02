<|
 "PureFunction" -> Function[n, Module[{count}, count[q_List, r_Integer] := If[r == Length[q], 1, Sum[If[And @@ Table[q[[k]] != c && Abs[q[[k]] - c] != r + 1 - k, {k, 1, r}], count[ReplacePart[q, r + 1 -> c], r + 1], 0], {c, 0, Length[q] - 1}]]; count[ConstantArray[0, n], 0]]],
 "LLMComment" -> "Number of ways of placing n nonattacking queens on an n X n board; translated from the provided Java backtracking code.",
 "SequenceClassification" -> "Combinatorial"
|>