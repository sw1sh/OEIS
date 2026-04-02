<|
 "ID" -> "A000778",
 "FormerIDs" -> {},
 "Revision" -> 15,
 "LastModified" -> "Feb 01 2022 01:14:40",
 "Sequence" -> {1, 2, 6, 18, 55, 173, 560, 1858, 6291, 21657, 75581, 266797, 950911, 3417339, 12369284, 45052514, 165002459, 607283489, 2244901889, 8331383609, 31030387439, 115948830659, 434542177289, 1632963760973, 6151850548775, 23229299473603, 87900903988155},
 "Name" -> "a(n) = Catalan(n) + Catalan(n+1) - 1.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000778/b000778.txt\">Table of n, a(n) for n = 0..200</a>", "J. R. Stembridge, <a href=\"http://dx.doi.org/10.1090/S0002-9947-97-01805-9\">Some combinatorial aspects of reduced words in finite Coxeter groups</a>, Trans. Amer. Math. Soc. 349 (1997), no. 4, 1285-1332."},
 "Formulae" -> {"D-finite with recurrence (n+2)*a(n) +(-5*n-4)*a(n-1) +(3*n+4)*a(n-2) +(5*n-16)*a(n-3) +2*(-2*n+7)*a(n-4)=0. - _R. J. Mathar_, Jun 17 2020"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000108.", "Equals A005807(n) - 1. Cf. A071716."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[CatalanNumber[n] + CatalanNumber[n + 1] - 1, {n, 0, 200}] (* _T. D. Noe_, Jun 20 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000108", "A005807", "A071716"},
 "PureFunction" -> Function[n, CatalanNumber[n] + CatalanNumber[n + 1] - 1],
 "LLMComment" -> "Computes a(n) = Catalan(n) + Catalan(n+1) - 1 directly using Wolfram's built-in CatalanNumber function.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 27
|>]
|>