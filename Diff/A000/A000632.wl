<|
 "PureFunction" -> Function[n, Module[{terms = n + 2, B}, B[_] = 0; Do[B[x_] = Normal[1 + (1/6)*x*(B[x]^3 + 3*B[x]*B[x^2] + 2*B[x^3]) + O[x]^(terms + 2)], {terms + 2}]; Coefficient[x*B[x]*(B[x] - 1) + O[x]^(terms + 2), x, n]]],
 "LLMComment" -> "Counts esters with n carbon atoms up to structural isomerism, computed via the generating function A(x) = x*B(x)*(B(x)-1) where B(x) is the g.f. for alkyl groups (A000598), iteratively solved.",
 "SequenceClassification" -> "Combinatorial"
|>