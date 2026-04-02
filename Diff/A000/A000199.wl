<|
 "PureFunction" -> Function[n, Coefficient[1 + Sum[q^k^2/Product[(1 + q^i)^2, {i, 1, k}], {k, 1, Floor[Sqrt[2*n - 1]]}], q, 2*n - 1]],
 "LLMComment" -> "Coefficient of q^(2n-1) in Ramanujan's mock theta function f(q); translated from the provided Mathematica/PARI code.",
 "SequenceClassification" -> "Analytic"
|>