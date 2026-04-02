<|
 "PureFunction" -> Function[n, If[n == 0, 1, Module[{dx = {2, 1, -1, -2, -1, 1}, dy = {0, 1, 1, 0, -1, -1}}, extend[2, 0, 1, 0, {{0, 0}}, n - 1, dx, dy]]]],
 "LLMComment" -> "Number of n-step spiral self-avoiding walks on hexagonal lattice; translated from the given Java backtracking code.",
 "SequenceClassification" -> "Combinatorial"
|>