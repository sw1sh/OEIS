<|
 "PureFunction" -> Function[n, Module[{t0 = 0}, Do[t0 = t0 + (2^j/j!)*k!*Binomial[-3*(k + 1), n - k - j], {j, 0, n}, {k, 0, n - j}]; n!*t0]],
 "LLMComment" -> "Counts 3 x n Latin rectangles with first row in order, computed via the double sum formula involving binomial coefficients with negative upper index.",
 "SequenceClassification" -> "Combinatorial"
|>