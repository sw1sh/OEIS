<|
 "PureFunction" -> Function[n, Module[{a, x1, x2, x3}, a = 0; For[x1 = 1, x1 <= n^2, x1++, For[x2 = x1 + 1, x2 <= Floor[(n - x1^(1/2))^2], x2++, x3 = (n - x1^(1/2) - x2^(1/2))^2; If[Floor[x3] >= x2 + 1, a = a + Floor[x3 - x2]]]]; a]],
 "LLMComment" -> "Counts the number of ways to write n as a sum of exactly three square roots of distinct positive integers (partitions into non-integral powers), using a triple nested loop over integer pairs and computing the third term as a range count.",
 "SequenceClassification" -> "Combinatorial"
|>