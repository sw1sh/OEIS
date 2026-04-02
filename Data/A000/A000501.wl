<|
 "ID" -> "A000501",
 "FormerIDs" -> {},
 "Revision" -> 15,
 "LastModified" -> "Feb 01 2022 01:00:02",
 "Sequence" -> {1, 1, 3, 10, 27, 74, 201, 548, 1490, 4051, 11013, 29937, 81377, 221206, 601302, 1634508, 4443055, 12077476, 32829984, 89241150, 242582597, 659407867, 1792456423, 4872401723, 13244561064, 36002449668, 97864804714, 266024120300, 723128532145, 1965667148572},
 "Name" -> "a(n) = floor(cosh(n)).",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000501/b000501.txt\">Table of n, a(n) for n = 0..250</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000471."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Corrected and extended by _Franklin T. Adams-Watters_, Apr 26 2006"},
 "MathematicaCode" -> {"Table[Floor[Cosh[n]], {n, 0, 50}] (* _T. D. Noe_, Jun 20 2012 *)"},
 "MapleCode" -> {"f := n->floor(evalf(cosh(n)));"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000471"},
 "PureFunction" -> Function[n, Floor[Cosh[n]]],
 "LLMComment" -> "Computes floor(cosh(n)) directly using the hyperbolic cosine function.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 30
|>]
|>