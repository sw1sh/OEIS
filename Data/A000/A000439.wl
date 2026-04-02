<|
 "ID" -> "A000439",
 "FormerIDs" -> {"M4608", "N1965"},
 "Revision" -> 50,
 "LastModified" -> "May 15 2023 11:50:53",
 "Sequence" -> {9, 30, 69, 133, 230, 369, 560, 814, 1143, 1560, 2079, 2715, 3484, 4403, 5490, 6764, 8245, 9954, 11913, 14145, 16674, 19525, 22724, 26298, 30275, 34684, 39555, 44919, 50808, 57255, 64294, 71960, 80289, 89318, 99085, 109629, 120990, 133209, 146328, 160390, 175439, 191520, 208679},
 "Name" -> "Powers of rooted tree enumerator.",
 "Comments" -> {},
 "References" -> {"J. Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 150.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Simon Plouffe, <a href=\"https://arxiv.org/abs/0911.4975\">Approximations de séries génératrices et quelques conjectures</a>, Dissertation, Université du Québec à Montréal, 1992; arXiv:0911.4975 [math.NT], 2009.", "Simon Plouffe, <a href=\"/A000051/a000051_2.pdf\">1031 Generating Functions</a>, Appendix to Thesis, Montreal, 1992", "<a href=\"/index/Ro#rooted\">Index entries for sequences related to rooted trees</a>", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>", "<a href=\"/index/Rec#order_05\">Index entries for linear recurrences with constant coefficients</a>, signature (5,-10,10,-5,1)."},
 "Formulae" -> {"a(n) = (n^4 + 18*n^3 + 83*n^2 + 114*n)/24. - _Philippe Deléham_, Feb 13 2004", "G.f.: (2*x^3 - 9*x^2 + 15*x - 9)/(x - 1)^5. - _Jinyuan Wang_, Mar 17 2020"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Joerg Arndt_, May 09 2013"},
 "MathematicaCode" -> {"Table[(n^4 + 18 n^3 + 83 n^2 + 114 n) / 24, {n, 50}] (* _Vincenzo Librandi_, Mar 18 2020 *)", "LinearRecurrence[{5,-10,10,-5,1},{9,30,69,133,230},50] (* _Harvey P. Dale_, May 15 2023 *)"},
 "MapleCode" -> {"A000439:=(2*z-3)*(z**2-3*z+3)/(z-1)**5; # conjectured by _Simon Plouffe_ in his 1992 dissertation"},
 "OtherCode" -> <|
 "PARI" -> {"a(n) = (n^4 + 18*n^3 + 83*n^2 + 114*n)/24; \\\\ _Jinyuan Wang_, Mar 17 2020"},
 "Magma" -> {"[(n^4 + 18*n^3 + 83*n^2 + 114*n)/24: n in [1..50]]; // _Vincenzo Librandi_, Mar 18 2020"},
 "Python" -> {"def a(n): return (n**4 + 18*n**3 + 83*n**2 + 114*n)//24\nprint([a(n) for n in range(1, 44)]) # _Michael S. Branicky_, Sep 30 2021"}
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, (n^4 + 18*n^3 + 83*n^2 + 114*n)/24],
 "LLMComment" -> "Computes the nth term of a polynomial sequence related to powers of the rooted tree enumerator using the closed-form formula (n^4 + 18n^3 + 83n^2 + 114n)/24.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 43
|>]
|>