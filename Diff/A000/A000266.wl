<|
 "PureFunction" -> Function[n, n!*Sum[(-1)^i/(i!*2^i), {i, 0, Floor[n/2]}]],
 "LLMComment" -> "Computes a(n) = n! * Sum_{i=0..floor(n/2)} (-1)^i/(i! * 2^i), which counts permutations weighted by the e.g.f. exp(-x^2/2)/(1-x); uses the closed-form partial sum formula.",
 "SequenceClassification" -> "Combinatorial"
|>