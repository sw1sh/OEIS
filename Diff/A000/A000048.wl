<|
 "PureFunction" -> Function[n, If[n == 0, 1, DivisorSum[n, MoebiusMu[#1]*2^(n/#1) & , OddQ]/(2*n)]],
 "LLMComment" -> "Computes the number of n-bead necklaces with two interchangeable colors and primitive period n using a Mobius transform over odd divisors.",
 "SequenceClassification" -> "Combinatorial"
|>