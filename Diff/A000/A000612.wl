<|
 "PureFunction" -> Function[n, Sum[(1/Function[p, Product[Function[c, j^c*c!][Coefficient[p, x, j]], {j, 1, Exponent[p, x]}]][Total[x^l]])*2^Function[w, Sum[Product[2^GCD[t, l[[i]]], {i, 1, Length[l]}], {t, 1, w}]/w][If[l == {}, 1, LCM @@ l]], {l, IntegerPartitions[n]}]/2],
 "LLMComment" -> "Counts P-equivalence classes of switching functions of n or fewer variables divided by 2, using Burnside's lemma over integer partitions of n.",
 "SequenceClassification" -> "Combinatorial"
|>