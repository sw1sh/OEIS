<|
 "PureFunction" -> Function[n, Module[{a = {1, 2, 2}, m = 3}, While[Length[a] < n, a = Join[a, ConstantArray[Mod[m, 2, 1], a[[m]]]]; m++]; a[[n]]]],
 "LLMComment" -> "Computes the n-th term of the Kolakoski sequence using a self-referential iterative process where each term describes the length of runs of 1s and 2s.",
 "SequenceClassification" -> "Recursive"
|>