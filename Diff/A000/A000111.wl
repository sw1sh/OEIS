<|
 "PureFunction" -> Function[n, If[EvenQ[n], Abs[EulerE[n]], Abs[(2^(n + 1)*(2^(n + 1) - 1)*BernoulliB[n + 1])/(n + 1)]]],
 "LLMComment" -> "Euler up/down numbers (zigzag numbers): for even n uses Euler numbers, for odd n uses Bernoulli numbers; these count alternating permutations and appear as coefficients in the e.g.f. sec(x)+tan(x).",
 "SequenceClassification" -> "Combinatorial"
|>