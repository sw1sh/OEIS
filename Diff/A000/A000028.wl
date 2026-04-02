<|
 "PureFunction" -> Function[n, Block[{k = 1, cnt = 0}, While[cnt < n, k++; If[k > 1 && OddQ[Total[DigitCount[FactorInteger[k][[All,2]], 2, 1]]], cnt++]]; k]],
 "LLMComment" -> "Returns the n-th number k>1 whose prime factorization exponents have an odd total count of 1-bits in binary.",
 "SequenceClassification" -> "NumberTheoretic"
|>