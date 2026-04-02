<|
 "PureFunction" -> Function[n, If[n == 1, 1, n^3*Times @@ (1 - 1/#1^2 & ) /@ FactorInteger[n][[All,1]]]],
 "LLMComment" -> "Order of SL(2, Z/nZ) = n^3 * Product(1 - 1/p^2). Special case: SL(2,Z_1) = {I} has order 1.",
 "SequenceClassification" -> "Algebraic"
|>