<|
 "PureFunction" -> Function[n, Module[{S}, S[k_] := S[k] = If[k < 4, {1, 1, 2*t, 4*t + 2*t^2}[[k + 1]], Expand[(k + 1 - t)*S[k - 1] - (1 - t)*(k - 2 + 3*t)*S[k - 2] - (1 - t)^2*(k - 5 + t)*S[k - 3] + (1 - t)^3*(k - 3)*S[k - 4]]]; Coefficient[S[n], t, 1]/2]],
 "LLMComment" -> "Computes half the number of permutations of length n with exactly 1 rising or falling succession, using a recursive polynomial generating function S[n] in t and extracting the coefficient of t^1.",
 "SequenceClassification" -> "Combinatorial"
|>