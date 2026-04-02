<|
 "ID" -> "A000723",
 "FormerIDs" -> {"M3180", "N1289"},
 "Revision" -> 42,
 "LastModified" -> "Jun 01 2025 00:53:23",
 "Sequence" -> {1, 3, 840, 54486432000, 68523655451482690147713024000000, 2753622660283944533494648206058191857701074569760095316814277221684346880000000000000},
 "Name" -> "Invertible Boolean functions of n variables.",
 "Comments" -> {"Equivalence classes of invertible maps from {0,1}^n to {0,1}^n, under action of (C_2)^n on domain and permutation of variables on range. - _Sean A. Irvine_, Mar 15 2011", "Also the number of distinct adjacency matrices of the n-hypercube graph Q_n. - _Eric W. Weisstein_, Mar 31 2017"},
 "References" -> {"M. A. Harrison, The number of classes of invertible Boolean functions, J. ACM 10 (1963), 25-28.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000723/b000723.txt\">Table of n, a(n) for n = 1..8</a>", "M. A. Harrison, <a href=\"/A000653/a000653.pdf\">The number of classes of invertible Boolean functions</a>, J. ACM 10 (1963), 25-28. [Annotated scan of page 27 only]", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/AdjacencyMatrix.html\">Adjacency Matrix</a>", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/HypercubeGraph.html\">Hypercube Graph</a>", "<a href=\"/index/Bo#Boolean\">Index entries for sequences related to Boolean functions</a>"},
 "Formulae" -> {"a(n) = (2^n-1)!/n!. - _Sean A. Irvine_, Mar 15 2011"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Mar 14 2011"},
 "MathematicaCode" -> {"f[n_] := (2^n - 1)!/n!; Array[f, 6] (* _Robert G. Wilson v_, Mar 14 2011 *)", "Table[Gamma[2^n]/n!, {n, 6}] (* _Eric W. Weisstein_, Mar 31 2017 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Magma" -> {"[Factorial(2^n - 1)/Factorial(n): n in [1..10]]; // _Vincenzo Librandi_, Mar 28 2012"}
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, (2^n - 1)!/n!],
 "LLMComment" -> "Counts invertible Boolean functions of n variables using the closed form (2^n - 1)!/n!, computed directly via factorials.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 6
|>]
|>