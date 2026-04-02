<|
 "PureFunction" -> Function[n, If[n < 0, Missing["NotAvailable"], If[n < 4, 0, Coefficient[x*((1/6)*((b[x] - 1)^3 + 3*(b[x] - 1)*(b[x^2] - 1) + 2*(b[x^3] - 1))), x, n]]]],
 "LLMComment" -> "Number of tertiary alcohols; translated from the Java cycle-index code using cycle_index(S3,B(x)-1) with B(x) the generating function for A000598.",
 "SequenceClassification" -> "Combinatorial"
|>