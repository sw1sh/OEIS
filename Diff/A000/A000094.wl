<|
 "PureFunction" -> Function[n, If[n == 1, 0, PartitionsP[n - 1] - (n - 1)]],
 "LLMComment" -> "Number of trees of diameter 4; translated from Mathematica code ReplacePart[Table[PartitionsP[n]-n,{n,0,45}],0,1].",
 "SequenceClassification" -> "Combinatorial"
|>