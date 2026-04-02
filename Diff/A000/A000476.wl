<|
 "PureFunction" -> Function[n, Module[{sigma, ds, su}, sigma[t_, u_] = (1 - 2*t^2*u^2 - 2*t^2*(1 + t)*u^3 + 3*t^4*u^4)/((1 - t*u)*(1 - (1 + 2*t)*u - t*u^2 + t^3*u^3)); ds[t_, k_] := D[sigma[t, u], {u, k}] /. u -> 0; su[k_] := Sum[Coefficient[ds[t, k]/k!, t, j]*(k - j)!*(y - 1)^j, {j, 0, k}]; Coefficient[su[n], y, 1]]],
 "LLMComment" -> "Counts permutations of an n-sequence discordant with three given permutations in n-1 places; computed via coefficient extraction from a generating function involving sigma(t,u).",
 "SequenceClassification" -> "Combinatorial"
|>