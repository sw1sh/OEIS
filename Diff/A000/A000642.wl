<|
 "PureFunction" -> Function[n, If[n < 1, Missing["NotAvailable"], Module[{terms = n, B, A}, B[_] = 0; Do[B[x_] = Normal[1 + (1/6)*x*(B[x]^3 + 3*B[x]*B[x^2] + 2*B[x^3]) + O[x]^terms], {terms}]; A[x_] = (1/2)*x*(B[x^2] + B[x]^2) + O[x]^terms; Coefficient[A[x], x, n - 1]]]],
 "LLMComment" -> "Number of isomeric hydrocarbons of the acetylene series with carbon content n; translated directly from the Mathematica generating-function iteration.",
 "SequenceClassification" -> "Combinatorial"
|>