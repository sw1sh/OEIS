<|
 "PureFunction" -> Function[n, Piecewise[{{20, n == 6}}, (81/80)*n^6 - (405/16)*n^5 + (4113/16)*n^4 - (21267/16)*n^3 + (140357/40)*n^2 - (7587/2)*n]],
 "LLMComment" -> "Counts discordant permutations; uses the closed-form degree-6 polynomial valid for n >= 7, with a special case for n=6 (offset).",
 "SequenceClassification" -> "Combinatorial"
|>