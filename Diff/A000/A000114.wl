<|
 "PureFunction" -> Function[n, If[n == 2, 3, (n^2/2)*Times @@ (1 - 1/#1^2 & ) /@ Select[Divisors[n], PrimeQ]]],
 "LLMComment" -> "Number of cusps of the principal congruence subgroup Gamma-hat(n); uses the formula (n^2/2)*Product_{p|n, p prime}(1-1/p^2) with special case a(2)=3.",
 "SequenceClassification" -> "NumberTheoretic"
|>