<|
 "PureFunction" -> Function[n, Module[{a}, a[0] = 1; a[1] = 1; a[k_Integer] := a[k] = (Sum[j*a[j]*Sum[a[i]*a[k - i - j - 1], {i, 0, k - j - 1}], {j, 1, k - 1}] + (2/3)*(k - 1)*a[(k - 1)/3])/(k - 1); a[_] = 0; a[n]]],
 "LLMComment" -> "Counts steric rooted ternary trees (alkyl radicals with stereoisomers), computed via a recursive formula derived from the functional equation A(x) = 1 + x*(A(x)^3 + 2*A(x^3))/3.",
 "SequenceClassification" -> "Combinatorial"
|>