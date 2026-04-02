<|
 "PureFunction" -> Function[n, Round[4!*Sum[JacobiSymbol[-n, 2*k + 1]/(2*k + 1)^5, {k, 0, 2000}]*((2*(n/Pi))^5/Sqrt[n])]],
 "LLMComment" -> "Generalized class numbers c_(n,2); translated from the Mathematica code c[a_/;a>1,n_,km_]:=(2n)! L[a,2n+1,km] (2a/Pi)^(2n+1)/Sqrt[a] // Round with n=2.",
 "SequenceClassification" -> "NumberTheoretic"
|>