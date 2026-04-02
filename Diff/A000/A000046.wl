<|
 "PureFunction" -> Function[n, If[n == 0, 1, (DivisorSum[n, If[OddQ[#1], MoebiusMu[#1]*2^(n/#1), 0] & ]/(2*n) + DivisorSum[n, MoebiusMu[n/#1]*2^Floor[#1/2] & ])/2]],
 "LLMComment" -> "Computes the number of primitive bracelets (necklaces allowing turnover) where complements are equivalent using Moebius inversion.",
 "SequenceClassification" -> "Combinatorial"
|>