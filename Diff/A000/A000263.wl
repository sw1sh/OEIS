<|
 "PureFunction" -> Function[n, Module[{a = 0, x1, x2}, For[x1 = 1, x1 <= n^2, x1++, x2 = (n - x1^(1/2))^2; If[Floor[x2] >= x1 + 1, a = a + Floor[x2 - x1]]]; a]],
 "LLMComment" -> "Counts partitions of n into two non-integral powers (non-perfect-square summands x1+x2=n where neither is a perfect square), computed by iterating over possible first parts and accumulating valid second parts.",
 "SequenceClassification" -> "Combinatorial"
|>