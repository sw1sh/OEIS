<|
 "PureFunction" -> Function[n, Times @@ (First[#1]^Floor[Last[#1]/2] & ) /@ FactorInteger[n]],
 "LLMComment" -> "Computes the square root of the largest square dividing n using the multiplicative formula a(p^e) = p^Floor[e/2] applied via FactorInteger.",
 "SequenceClassification" -> "NumberTheoretic"
|>