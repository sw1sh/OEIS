<|
 "PureFunction" -> Function[n, Module[{m = n - 4, x, s, S}, s = Normal[Series[1/(1 - x), {x, 0, m}]]; Do[s = Normal[Series[s/(1 - x^k)^Coefficient[s, x, k], {x, 0, m}]], {k, 2, m}]; S = s - 1; Coefficient[Normal[Series[4*(13 + 14*S + 3*S^2)*((1 + S)/(1 - S)^7), {x, 0, m}]], x, m]]],
 "LLMComment" -> "Series-parallel numbers; translated directly from the Mathematica generating-function code using the A000084 power series construction.",
 "SequenceClassification" -> "Combinatorial"
|>