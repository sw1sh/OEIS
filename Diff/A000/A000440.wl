<|
 "PureFunction" -> Function[n, Module[{sigma, ds, f}, sigma[t_, u_] := (1 - 2*t^2*u^2 - 2*t^2*(1 + t)*u^3 + 3*t^4*u^4)/((1 - t*u)*(1 - (1 + 2*t)*u - t*u^2 + t^3*u^3)); ds[t_, m_] := D[sigma[t, u], {u, m}] /. u -> 0; f[m_, k_] := Coefficient[Sum[Coefficient[ds[t, m]/m!, t, j]*(m - j)!*(y - 1)^j, {j, 0, m}], y, k]; f[n, 4]]],
 "LLMComment" -> "Counts permutations of an n-sequence discordant with three given permutations in n-4 places; computed via the coefficient of y^4 in a generating-function sum involving sigma_{n,k}.",
 "SequenceClassification" -> "Combinatorial"
|>