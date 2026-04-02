<|
 "PureFunction" -> Function[n, Module[{nn = 40, S3, T, z}, If[n > 40, Missing["NotAvailable"], S3[f_, h_, x_] := f[h, x]^3/6 + f[h, x]*(f[h, x^2]/2) + f[h, x^3]/3; Clear[T]; T[-1, z_] := 1; T[h_, z_] := T[h, z] = Table[z^k, {k, 0, nn}] . Take[CoefficientList[z^(nn + 1) + 1 + S3[T, h - 1, z]*z, z], nn + 1]; Sum[Take[CoefficientList[z^(nn + 1) + (T[h, z] - T[h - 1, z])^2/2 + (T[h, z^2] - T[h - 1, z^2])/2, z], nn + 1], {h, 0, Floor[nn/2]}][[n + 1]]]]],
 "LLMComment" -> "Number of bicentered hydrocarbons with n atoms; translated directly from the provided Mathematica code (Rains and Sloane algorithm).",
 "SequenceClassification" -> "Combinatorial"
|>