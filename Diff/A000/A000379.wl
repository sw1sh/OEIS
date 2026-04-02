<|
 "PureFunction" -> Function[n, Module[{count = 0, k = 0}, While[count < n, k++; If[EvenQ[Total[(DigitCount[#1, 2, 1] & ) /@ If[k == 1, {}, FactorInteger[k][[All,2]]]]], count++]]; k]],
 "LLMComment" -> "n-th number with even total 1-bits in exponents of prime factorization. 1 has 0 bits (even).",
 "SequenceClassification" -> "NumberTheoretic"
|>