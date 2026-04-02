<|
 "PureFunction" -> Function[n, Which[n == -1, 1, n == 0, 2, True, Module[{vars, reps, maps}, vars = Array[x, n]; reps = BooleanFunctionRepresentatives[vars, GroupActions -> {"Negations", "Permutations", "OutputNegation"}]; Length[reps]]]],
 "LLMComment" -> "Number of NPN-equivalence classes of Boolean functions; translated from the Java implementation using wreath exponentiation/cycle index into WL via BooleanFunctionRepresentatives under negations, permutations, and output negation.",
 "SequenceClassification" -> "Combinatorial"
|>