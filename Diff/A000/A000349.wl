<|
 "PureFunction" -> Function[n, Module[{S, res}, S[k_] := S[k] = Which[k == 0, 1, k == 1, 1, k == 2, 2*t, k == 3, 4*t + 2*t^2, True, Expand[(k + 1 - t)*S[k - 1] - (1 - t)*(k - 2 + 3*t)*S[k - 2] - (1 - t)^2*(k - 5 + t)*S[k - 3] + (1 - t)^3*(k - 3)*S[k - 4]]]; Ceiling[Coefficient[S[n], t, 2]/2]]],
 "LLMComment" -> "Computes half the number of permutations of length n with exactly 2 rising or falling successions, using the generating polynomial recurrence S[n](t) from A002464 and extracting the coefficient of t^2.",
 "SequenceClassification" -> "Combinatorial"
|>