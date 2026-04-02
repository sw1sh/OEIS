<|
 "ID" -> "A000506",
 "FormerIDs" -> {"M5322", "N2313"},
 "Revision" -> 24,
 "LastModified" -> "Jan 05 2022 00:31:13",
 "Sequence" -> {61, 841, 7311, 51663, 325446, 1910706, 10715506, 58258210, 309958755, 1623847695, 8412276585, 43220104041, 220683627988, 1121561317408, 5679711010548, 28683869195556, 144552802373145, 727271783033445},
 "Name" -> "One half of the number of permutations of [n] such that the differences have 5 runs with the same signs.",
 "Comments" -> {},
 "References" -> {"L. Comtet, Advanced Combinatorics, Reidel, 1974, p. 260, #13", "F. N. David, M. G. Kendall and D. E. Barton, Symmetric Function and Allied Tables, Cambridge, 1966, p. 260.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {},
 "Formulae" -> {"Limit_{n->infinity} 16*a(n)/5^n = 1. - _Philippe Deléham_, Feb 22 2004"},
 "Examples" -> {},
 "CrossReferences" -> {"A diagonal of A008970."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {6, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Emeric Deutsch_, Feb 21 2004"},
 "MathematicaCode" -> {"p[n_ /; n >= 2, 1] = 2; p[n_ /; n >= 2, k_] /; 1 <= k <= n := p[n, k] = k*p[n-1, k] + 2*p[n-1, k-1] + (n-k)*p[n-1, k-2]; p[n_, k_] = 0; t[n_, k_] := p[n, k]/2; a[n_] := t[n, 5]; Table[a[n], {n, 6, 23}] (* _Jean-François Alcover_, Feb 09 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A008970"},
 "PureFunction" -> Function[n, Module[{p}, p[m_, k_] := p[m, k] = Which[k < 1 || k > m, 0, m >= 2 && k == 1, 2, m >= 2 && 1 <= k <= m, k*p[m - 1, k] + 2*p[m - 1, k - 1] + (m - k)*p[m - 1, k - 2], True, 0]; p[2, 1] = 2; p[n, 5]/2]],
 "LLMComment" -> "Computes half the number of permutations of [n] with exactly 5 sign runs in differences, using a recursive formula p[n,k] for the count of such permutations with k runs.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 18
|>]
|>