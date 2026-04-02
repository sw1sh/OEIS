<|
 "PureFunction" -> Function[n, Module[{count = 0, k = -1}, While[count < n, k++; If[Mod[Fibonacci[k], 10^Max[1, IntegerLength[k]]] === k, count++]]; k]],
 "LLMComment" -> "n-th Fibonacci automorphic number: F(m) mod 10^IntegerLength(m) = m.",
 "SequenceClassification" -> "NumberTheoretic"
|>