<|
 "ID" -> "A000559",
 "FormerIDs" -> {"M4858", "N2076"},
 "Revision" -> 41,
 "LastModified" -> "Nov 26 2025 15:59:31",
 "Sequence" -> {1, 12, 110, 945, 8092, 70756, 638423, 5971350, 57996774, 585092607, 6128147610, 66579524648, 749542556193, 8733648533696, 105203108066962, 1308549777461505, 16787682400875456, 221901108871482760, 3018891886411332135, 42230736603244134242},
 "Name" -> "Generalized Stirling numbers of second kind.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000559/b000559.txt\">Table of n, a(n) for n = 3..100</a>", "P. Blasiak, K. A. Penson and A. I. Solomon, <a href=\"https://arxiv.org/abs/quant-ph/0402027\">The general boson normal ordering problem</a>, arXiv:quant-ph/0402027, 2004.", "R. Fray, <a href=\"https://www.fq.math.ca/Scanned/5-4/fray.pdf\">A generating function associated with the generalized Stirling numbers</a>, Fib. Quart. 5 (1967), 356-366."},
 "Formulae" -> {"E.g.f.: (1/3!) * (exp(exp(x) - 1) - 1)^3. - _Vladeta Jovovic_, Sep 28 2003", "a(n) = Sum_{k=0..n} Stirling2(n,k) * Stirling2(k,3)."},
 "Examples" -> {},
 "CrossReferences" -> {"Column k=3 of A130191.", "Cf. A000558, A046817."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {3, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _David W. Wilson_, Jan 13 2000"},
 "MathematicaCode" -> {"nn = 23; t = Range[0, nn]! CoefficientList[Series[1/6*(Exp[Exp[x] - 1] - 1)^3, {x, 0, nn}], x]; Drop[t, 3] (* _T. D. Noe_, Aug 10 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000558", "A046817", "A130191"},
 "PureFunction" -> Function[n, Sum[StirlingS2[n, k]*StirlingS2[k, 3], {k, 0, n}]],
 "LLMComment" -> "Generalized Stirling numbers of the second kind: a(n) = sum over k of S(n,k)*S(k,3), computed directly via the double sum formula.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 20
|>]
|>