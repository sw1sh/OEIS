<|
 "PureFunction" -> Function[n, Max[(Length[NestWhileList[Flatten[{Reverse[Take[#1, First[#1]]], Take[#1, -(Length[#1] - First[#1])]}] & , #1, First[#1] != 1 & ]] - 1 & ) /@ Permutations[Range[n]]]],
 "LLMComment" -> "Topswops maximum stopping time; directly translated from the given Mathematica code using permutation search.",
 "SequenceClassification" -> "Combinatorial"
|>