<|
 "PureFunction" -> Function[n, Module[{K}, K[0, 0] = 1; K[nn_, 0] := K[nn, 0] = nn*K[nn - 1, 0] + (-1)^nn; K[nn_, j_] := K[nn, j] = (1/j)*(nn*(nn + 1 - 2*j)*K[nn - 1, j - 1] + nn*(nn - 1)*K[nn - 2, j - 1]); K[n, 2]]],
 "LLMComment" -> "Counts 3-line Latin rectangles of order n using a recursive formula for K(n,j) with K(n,2) giving the result.",
 "SequenceClassification" -> "Combinatorial"
|>