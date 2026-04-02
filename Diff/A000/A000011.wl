<|
 "PureFunction" -> Function[n, If[n == 0, 1, 2^(Quotient[n, 2] - 1) + DivisorSum[n, EulerPhi[2*#1]*2^(n/#1) & ]/(4*n)]],
 "LLMComment" -> "Number of necklaces with n beads of 2 colors, no turning over allowed, up to rotation. Uses Burnside's lemma with Euler's phi function.",
 "SequenceClassification" -> "Combinatorial"
|>