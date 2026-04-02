<|
 "PureFunction" -> Function[n, Module[{A, g}, A = Table[1, {n}]; Do[A[[m + 1]] = (2/m)*Sum[Sum[d*A[[d]], {d, Divisors[i]}]*A[[m - i + 1]], {i, 1, m}], {m, 1, n - 1}]; g = x*Sum[A[[k]]*x^(k - 1), {k, 1, n}]; Coefficient[g + (g /. x -> x^2) - g^2, x, n]]],
 "LLMComment" -> "Number of signed trees with n nodes; translated directly from the given Mathematica code b[M_] and seq[n_].",
 "SequenceClassification" -> "Combinatorial"
|>