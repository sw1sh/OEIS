<|
 "PureFunction" -> Function[n, If[n == 0, 1, DivisorSum[n, EulerPhi[#1]*2^(n/#1) & ]/(2*n) + If[OddQ[n], 2^((n - 1)/2), 2^(n/2 - 2) + 2^(n/2 - 1)]]],
 "LLMComment" -> "Number of bracelets (necklaces with turning over) with n beads of 2 colors. Uses Burnside's lemma counting orbits under dihedral group.",
 "SequenceClassification" -> "Combinatorial"
|>