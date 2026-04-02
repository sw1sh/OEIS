<|
 "PureFunction" -> Function[n, Permanent[Array[Boole[PrimeQ[2*#1 + 2*#2 - 1]] & , {n, n}]]],
 "LLMComment" -> "Counts pairings of {1..2n} where each pair sums to a prime, computed as the permanent of an n x n 0-1 matrix where entry (i,j) is 1 iff 2i+2j-1 is prime.",
 "SequenceClassification" -> "Combinatorial"
|>