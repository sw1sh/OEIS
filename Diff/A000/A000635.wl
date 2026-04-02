<|
 "PureFunction" -> Function[n, Coefficient[Module[{terms = n + 5, B, B642, A, x}, B[_] = 0; Do[B[x_] = Normal[1 + (1/6)*x*(B[x]^3 + 3*B[x]*B[x^2] + 2*B[x^3]) + O[x]^terms], terms]; B642[x_] = (1/2)*x*(B[x^2] + B[x]^2) + O[x]^terms; A[x_] = B642[x]/(1 - B642[x]); A[x]], x, n]],
 "LLMComment" -> "Number of paraffins C_n H_{2n} X Y with n carbon atoms; translated from the given Mathematica generating-function iteration via A000642.",
 "SequenceClassification" -> "Combinatorial"
|>