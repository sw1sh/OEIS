<|
 "PureFunction" -> Function[n, Module[{count = 0, k = -1}, While[count < n, k++; If[ !IntegerQ[k/4^IntegerExponent[k, 4]] || Mod[k/4^IntegerExponent[k, 4], 8] =!= 7, count++]]; k]],
 "LLMComment" -> "n-th nonneg int representable as sum of 3 squares (not of form 4^a(8b+7)). Legendre's theorem.",
 "SequenceClassification" -> "NumberTheoretic"
|>