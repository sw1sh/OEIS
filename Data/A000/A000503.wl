<|
 "ID" -> "A000503",
 "FormerIDs" -> {},
 "Revision" -> 108,
 "LastModified" -> "Nov 05 2025 15:35:22",
 "Sequence" -> {0, 1, -3, -1, 1, -4, -1, 0, -7, -1, 0, -226, -1, 0, 7, -1, 0, 3, -2, 0, 2, -2, 0, 1, -3, -1, 1, -4, -1, 0, -7, -1, 0, -76, -1, 0, 7, -1, 0, 3, -2, 0, 2, -2, 0, 1, -3, -1, 1, -4, -1, 0, -7, -1, 0, -46, -1, 0, 8, -1, 0, 3, -2, 0, 2, -2, 0, 1, -3, -1, 1, -4, -1, 0, -6, -1, 0, -33, -1, 0, 9, -1, 0, 3, -2, 0, 2, -2, 0, 1, -2, -1, 1, -3, -1, 0, -6, -1, 0, -26},
 "Name" -> "a(n) = floor(tan(n)).",
 "Comments" -> {"Every integer appears infinitely often. - _Charles R Greathouse IV_, Aug 06 2012", "Does not satisfy Benford's law [Whyman et al., 2016]. - _N. J. A. Sloane_, Feb 12 2017"},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000503/b000503.txt\">Table of n, a(n) for n = 0..1000</a>", "David P. Bellamy, Jeffrey C. Lagarias, and Felix Lazebnik, <a href=\"http://math.udel.edu/~lazebnik/papers/tan_n.pdf\">Proposed Problem: Large Values of Tan n</a>", "David P. Bellamy, Jeffrey C. Lagarias, Felix Lazebnik and Stephen M. Gagola, Jr., <a href=\"https://www.jstor.org/stable/2589040\">Large Values of Tangent: 10656</a>, The American Mathematical Monthly, Vol. 106, No. 8 (Oct., 1999), pp. 782-784.", "Daniel Forgues and Jon E. Schoenfield, <a href=\"/A000503/a000503_1.txt\">Discussion of A000503</a>", "G. Whyman, N. Ohtori, E. Shulzinger, and Ed. Bormashenko, <a href=\"https://doi.org/10.1016/j.physa.2016.06.054\">Revisiting the Benford law: When the Benford-like distribution of leading digits in sets of numerical data is expectable?</a>, Physica A: Statistical Mechanics and its Applications, 461 (2016), 595-601.", "<a href=\"/index/Be#Benford\">Index entries for sequences related to Benford's law</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A293698 (indices of 1's).", "Cf. A005657, A000493, A000480, A000494, A000484, A088306, A195911, A195910, A037448, A258024."},
 "Keywords" -> {"sign", "easy", "nice"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Stefan Steinerberger_, Apr 09 2006"},
 "MathematicaCode" -> {"Table[Floor[Tan[n]], {n, 0, 100}] (* _Stefan Steinerberger_, Apr 09 2006 *)"},
 "MapleCode" -> {"f := n->floor(evalf(tan(n)));"},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=tan(n)\\1 \\\\ _Charles R Greathouse IV_, Sep 04 2014"},
 "Magma" -> {"[Floor(Tan(n)): n in [0..80]]; // _Vincenzo Librandi_, Jun 13 2015"}
|>,
 "CrossReferenceIDs" -> {"A000480", "A000484", "A000493", "A000494", "A005657", "A037448", "A088306", "A195910", "A195911", "A258024", "A293698"},
 "PureFunction" -> Function[n, Floor[Tan[n]]],
 "LLMComment" -> "Computes floor(tan(n)) for integer n using direct evaluation of the tangent function.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 100
|>]
|>