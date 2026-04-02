<|
 "PureFunction" -> Function[n, Module[{max = n + 5}, Rest[CoefficientList[Series[Product[1/(1 - x^k)^(k*(k + 1)*((k + 2)/6)), {k, 1, max}], {x, 0, max}], x]][[n]]]],
 "LLMComment" -> "Euler transform of tetrahedral numbers (A000292): a(n) is the coefficient of x^n in the product over k of 1/(1-x^k)^(k(k+1)(k+2)/6), computed via series expansion of that infinite product.",
 "SequenceClassification" -> "Combinatorial"
|>