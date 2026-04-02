<|
 "PureFunction" -> Function[n, If[n == 0, 0, Coefficient[Series[(x*(r[x]/6))*(1/(1 - x*R[x])^3 + 3/((1 - x*R[x])*(1 - x^2*R[x^2])) + 2/(1 - x^3*R[x^3])), {x, 0, n}], x, n]]],
 "LLMComment" -> "Number of paraffins C_n H_{2n-1} X_3 with n carbon atoms; implemented from the generating-function structure used by the Java code via A000598 and A000642.",
 "SequenceClassification" -> "Combinatorial"
|>