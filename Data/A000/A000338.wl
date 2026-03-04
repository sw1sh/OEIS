<|
 "ID" -> "A000338",
 "Sequence" -> {5, 18, 42, 75, 117, 168, 228, 297, 375, 462, 558, 663, 777, 900, 1032, 1173, 1323, 1482, 1650, 1827, 2013, 2208, 2412, 2625, 2847, 3078, 3318, 3567, 3825, 4092, 4368, 4653, 4947, 5250, 5562, 5883, 6213, 6552, 6900, 7257, 7623, 7998, 8382, 8775, 9177, 9588, 10008, 10437, 10875, 11322, 11778},
 "Name" -> "Expansion of x^3*(5-2*x)*(1-x^3)/(1-x)^4.",
 "Comments" -> {},
 "References" -> {"J. Riordan, Discordant permutations, Scripta Math., 20 (1954), 14-23.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000338/b000338.txt\">Table of n, a(n) for n = 3..1000</a>", "Simon Plouffe, <a href=\"https://arxiv.org/abs/0911.4975\">Approximations de séries génératrices et quelques conjectures</a>, Dissertation, Université du Québec à Montréal, 1992; arXiv:0911.4975 [math.NT], 2009.", "Simon Plouffe, <a href=\"/A000051/a000051_2.pdf\">1031 Generating Functions</a>, Appendix to Thesis, Montreal, 1992", "J. Riordan, <a href=\"/A000211/a000211.pdf\">Discordant permutations</a>, Scripta Math., 20 (1954), 14-23. [Annotated scanned copy]", "<a href=\"/index/Rec#order_03\">Index entries for linear recurrences with constant coefficients</a>, signature (3,-3,1)."},
 "Formulae" -> {"a(n) = 3*A095794(n-2), n>3. - _R. J. Mathar_, May 30 2022", "G.f.: (1+x+x^2)*(5-2*x)*x^3/(1-x)^3. - _Simon Plouffe_ in his 1992 dissertation", "Sum_{n>=3} 1/a(n) = log(3)/5 + Pi*sqrt(3)/45 = 0.3406424... - _R. J. Mathar_, Apr 22 2024", "a(n) = 5*A005448(n-2) -2*A005448(n-3). - _R. J. Mathar_, Apr 22 2024"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {3, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from Barbara Haas Margolius (margolius(AT)math.csuohio.edu), Feb 17 2001"},
 "MathematicaCode" -> {"nn = 100; CoefficientList[Series[(5 - 2 x) (1 - x^3)/(1 - x)^4, {x, 0, nn}], x] (* _T. D. Noe_, Jun 19 2012 *)", "LinearRecurrence[{3,-3,1},{5,18,42,75},60] (* _Harvey P. Dale_, Sep 20 2016 *)"},
 "MapleCode" -> {"ff := n->9/2*n^2-15/2*n; seq(ff(n), n=3..60); # Barbara Haas Margolius (margolius(AT)math.csuohio.edu), Feb 17 2001, sequence without a(3)."},
 "OtherCode" -> <|
 
|>,
 "FormerIDs" -> {"M3877", "N1589", "#50", "Apr", "22", "2024", "07:16:34"},
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Module[{r = Mod[n, 3]}, Which[r == 0, (3*n^2)/2 - (3*n)/2, r == 1, (3*n^2 - 3*n - 4)/2 + 3, r == 2, (3*n^2 - 3*n - 2)/2 + 1]]],
 "LLMComment" -> "Sequence defined by g.f. x^3*(5-2x)*(1-x^3)/(1-x)^4; computed via closed-form piecewise quadratic in n mod 3, derived from partial fraction decomposition of the generating function",
 "SequenceClassification" -> "Algebraic"
|>