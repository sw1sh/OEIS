<|
 "PureFunction" -> Function[n, CatalanNumber[Floor[n/2] - 1] - If[Mod[n, 4] == 0, CatalanNumber[n/4 - 1], 0] - If[Mod[n, 6] == 0, CatalanNumber[n/6 - 1], 0]],
 "LLMComment" -> "Computes the number of symmetrical dissections of an n-gon using Catalan numbers based on Guy's 1958 formula.",
 "SequenceClassification" -> "Combinatorial"
|>