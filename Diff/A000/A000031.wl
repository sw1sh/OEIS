<|
 "PureFunction" -> Function[n, If[n == 0, 1, DivisorSum[n, EulerPhi[#1]*2^(n/#1) & ]/n]],
 "LLMComment" -> "Computes the number of n-bead 2-color necklaces (cyclic necklaces) using Polya Enumeration Theorem/Burnside's Lemma for the cyclic group.",
 "SequenceClassification" -> "Combinatorial"
|>