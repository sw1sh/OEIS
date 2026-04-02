<|
 "ID" -> "A000352",
 "FormerIDs" -> {"M3954", "N1629"},
 "Revision" -> 65,
 "LastModified" -> "Feb 08 2023 16:40:07",
 "Sequence" -> {5, 29, 118, 418, 1383, 4407, 13736, 42236, 128761, 390385, 1179354, 3554454, 10696139, 32153963, 96592972, 290041072, 870647517, 2612991141, 7841070590, 23527406090, 70590606895, 211788597919, 635399348208, 1906265153508, 5718929678273, 17157057470297},
 "Name" -> "One half of the number of permutations of [n] such that the differences have three runs with the same signs.",
 "Comments" -> {},
 "References" -> {"L. Comtet, Advanced Combinatorics, Reidel, 1974, p. 260, #13", "F. N. David, M. G. Kendall and D. E. Barton, Symmetric Function and Allied Tables, Cambridge, 1966, p. 260.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000352/b000352.txt\">Table of n, a(n) for n = 4..400</a>", "E. Rodney Canfield and Herbert S. Wilf, <a href=\"http://arXiv.org/abs/math.CO/0609704\">Counting permutations by their runs up and down</a>, arXiv:math/0609704 [math.CO], 2006.", "Simon Plouffe, <a href=\"https://arxiv.org/abs/0911.4975\">Approximations de séries génératrices et quelques conjectures</a>, Dissertation, Université du Québec à Montréal, 1992; arXiv:0911.4975 [math.NT], 2009.", "Simon Plouffe, <a href=\"/A000051/a000051_2.pdf\">1031 Generating Functions</a>, Appendix to Thesis, Montreal, 1992", "<a href=\"/index/Rec#order_04\">Index entries for linear recurrences with constant coefficients</a>, signature (7,-17,17,-6)."},
 "Formulae" -> {"a(n) = (3^n-4*2^n-2*n+11)/4, n>=4. - _Tim Monahan_, Jul 14 2011", "G.f.: x^4*(5-6*x)/((1-3*x)*(1-2*x)*(1-x)^2).", "Limit_{n->infinity} 4*a(n)/3^n = 1. - _Philippe Deléham_, Feb 22 2004"},
 "Examples" -> {"a(4)=5 because the permutations of [4] with three sign runs are 1324, 1423, 2143, 2314, 2413 and their reversals."},
 "CrossReferences" -> {"a(n) = T(n, 3), where T(n, k) is the array defined in A008970.", "Cf. A000486, A000506."},
 "Keywords" -> {"nonn"},
 "Offset" -> {4, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Edited by _Emeric Deutsch_, Feb 18 2004"},
 "MathematicaCode" -> {"nn = 40; CoefficientList[Series[x^4*(5 - 6*x)/((1 - 3*x)*(1 - 2*x)*(1 - x)^2), {x, 0, nn}], x] (* _T. D. Noe_, Jun 19 2012 *)"},
 "MapleCode" -> {"A000352:=-(-5+6*z)/(3*z-1)/(2*z-1)/(z-1)**2; # [Conjectured by _Simon Plouffe_ in his 1992 dissertation.] [correct up to offset]", "# second Maple program:", "a:= n-> (<<0|0|1|2>>. <<7|1|0|0>, <-17|0|1|0>, <17|0|0|1>, <-6|0|0|0>>^n)[1, 4]:", "seq(a(n), n=4..30);  # _Alois P. Heinz_, Aug 26 2008"},
 "OtherCode" -> <|
 "PARI" -> {"a(n) = (3^n-4*2^n-2*n+11)/4;"}
|>,
 "CrossReferenceIDs" -> {"A000486", "A000506", "A008970"},
 "PureFunction" -> Function[n, (3^n - 4*2^n - 2*n + 11)/4],
 "LLMComment" -> "Computes half the number of permutations of [n] where differences have three runs with the same signs, using the closed form (3^n - 4*2^n - 2*n + 11)/4 valid for n >= 4.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 26
|>]
|>