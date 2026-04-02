<|
 "PureFunction" -> Function[n, Module[{A217, num, digits, k, kold}, A217[m_] := m*((m + 1)/2); num = n; digits = {}; k = Floor[(Sqrt[1 + 8*num] - 1)/2]; While[num > 0, AppendTo[digits, Floor[num/A217[k]]]; num = Mod[num, A217[k]]; kold = k; k = Floor[(Sqrt[1 + 8*num] - 1)/2]; While[k < kold - 1, AppendTo[digits, 0]; kold--]]; FromDigits[digits]]],
 "LLMComment" -> "Converts n to a base-triangular-numbers representation by greedily subtracting triangular numbers, collecting digits, and combining them into an integer.",
 "SequenceClassification" -> "NumberTheoretic"
|>