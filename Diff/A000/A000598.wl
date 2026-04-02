<|
 "PureFunction" -> Function[n, Module[{m = n + 2, gf, z}, gf = 0; Do[gf = Normal[1 + z*(gf^3/6 + (gf /. z -> z^2)*(gf/2) + (gf /. z -> z^3)/3) + O[z]^(m + 1)], {m + 1}]; SeriesCoefficient[gf, {z, 0, n}]]],
 "LLMComment" -> "Counts rooted ternary trees (or alkyl radicals) via iterative power series expansion of the functional equation A(x) = 1 + x*(A^3 + 3*A*A(x^2) + 2*A(x^3))/6.",
 "SequenceClassification" -> "Combinatorial"
|>