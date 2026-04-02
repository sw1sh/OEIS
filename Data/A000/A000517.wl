<|
 "ID" -> "A000517",
 "FormerIDs" -> {"M5431", "N2360"},
 "Revision" -> 38,
 "LastModified" -> "Nov 05 2025 15:21:39",
 "Sequence" -> {272, 7936, 137216, 1841152, 21253376, 222398464, 2174832640, 20261765120, 182172651520, 1594922762240, 13684856848384, 115620218667008, 965271355195392, 7984436548730880, 65569731961159680, 535438370914959360, 4353038473793372160, 35266789418949672960},
 "Name" -> "Number of permutations of length n with exactly three valleys.",
 "Comments" -> {},
 "References" -> {"F. N. David, M. G. Kendall and D. E. Barton, Symmetric Function and Allied Tables, Cambridge, 1966, p. 261.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000517/b000517.txt\">Table of n, a(n) for n = 7..200</a>", "Désiré André, <a href=\"https://doi.org/10.24033/bsmf.519\">Mémoire sur les séquences des permutations circulaires</a>, Bulletin de la S. M. F., tome 23 (1895), pp. 122-184.", "C. J. Fewster, D. Siemssen, <a href=\"https://arxiv.org/abs/1403.1723\">Enumerating Permutations by their Run Structure</a>, arXiv preprint arXiv:1403.1723 [math.CO], 2014.", "R. G. Rieper and M. Zeleke, <a href=\"http://arXiv.org/abs/math.CO/0005180\">Valleyless Sequences</a>, arXiv:math/0005180 [math.CO], 2000.", "<a href=\"/index/Rec#order_10\">Index entries for linear recurrences with constant coefficients</a>, signature (40, -700, 7056, -45360, 194304, -561728, 1082624, -1332224, 946176, -294912)."},
 "Formulae" -> {"G.f.: 16x^7(17-184x+636x^2-720x^3)/((1-2x)^4*(1-4x)^3*(1-6x)^2*(1-8x)). - _Ralf Stephan_, Sep 18 2003 [Proved by Désiré André, 1895, p.154, for circular permutations (see A008303). _Peter Luschny_, Aug 07 2019]"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000431, A000487.", "Column k=3 of A008303."},
 "Keywords" -> {"nonn"},
 "Offset" -> {7, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Ralf Stephan_, Sep 18 2003"},
 "MathematicaCode" -> {"nn = 20; Drop[CoefficientList[Series[16 x^7 (17 - 184 x + 636 x^2 - 720 x^3)/((1 - 2 x)^4*(1 - 4 x)^3*(1 - 6 x)^2*(1 - 8 x)), {x, 0, nn}], x], 7] (* _T. D. Noe_, Jun 20 2012 *)", "LinearRecurrence[{40, -700, 7056, -45360, 194304, -561728, 1082624, -1332224, 946176, -294912}, {272, 7936, 137216, 1841152, 21253376, 222398464, 2174832640, 20261765120, 182172651520, 1594922762240}, 20] (* _Jean-François Alcover_, Feb 09 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000431", "A000487", "A008303"},
 "PureFunction" -> Function[n, SeriesCoefficient[16*x^7*((17 - 184*x + 636*x^2 - 720*x^3)/((1 - 2*x)^4*(1 - 4*x)^3*(1 - 6*x)^2*(1 - 8*x))), {x, 0, n}]],
 "LLMComment" -> "Number of permutations of length n with exactly three valleys; translated from the Mathematica generating-function code.",
 "SequenceClassification" -> "Combinatorial"
|>