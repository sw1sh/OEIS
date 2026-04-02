<|
 "PureFunction" -> Function[n, Module[{psi, i, j, ip, jp}, psi[m_] := m*DivisorSum[m, MoebiusMu[#1]^2/#1 & ]; i = IntegerExponent[n, 2]; j = IntegerExponent[n, 3]; ip = If[i < 6, Floor[i/2], 3]; jp = If[j < 2, 0, 1]; psi[n]/(2^ip*3^jp)]],
 "LLMComment" -> "Counts transformation groups of order n using Dedekind's psi function divided by correction factors based on the 2-adic and 3-adic valuations of n.",
 "SequenceClassification" -> "NumberTheoretic"
|>