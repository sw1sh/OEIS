<|
 "PureFunction" -> Function[n, n!*(1 + Sum[1/i, {i, 1, n}])],
 "LLMComment" -> "Computes n!*(1 + HarmonicNumber[n]) using the closed-form formula directly; for n=0 the sum is empty so a(0)=1.",
 "SequenceClassification" -> "Combinatorial"
|>