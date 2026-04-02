<|
 "PureFunction" -> Function[n, Module[{terms = n + 1, r, x, A}, r[_] = 0; Do[r[x_] = Normal[1 + (1/6)*x*(r[x]^3 + 3*r[x]*r[x^2] + 2*r[x^3]) + O[x]^terms], terms]; A[x_] = Normal[(r[x]^10 + r[x]^2*r[x^2]^4 + 2*r[x^2]^5)/4 + O[x]^terms]; Coefficient[A[x], x, n]]],
 "LLMComment" -> "Number of alkyls C_{n+15} H_{2n+10} (Anthr.); translated directly from the Mathematica generating-function iteration using r(x)=A000598(x).",
 "SequenceClassification" -> "Combinatorial"
|>