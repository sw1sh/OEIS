<|
 "ID" -> "A000495",
 "FormerIDs" -> {"N1373"},
 "Revision" -> 17,
 "LastModified" -> "Feb 01 2022 00:59:41",
 "Sequence" -> {0, 1, 4, 10, 27, 74, 202, 548, 1490, 4052, 11013, 29937, 81377, 221207, 601302, 1634509, 4443055, 12077476, 32829985, 89241150, 242582598, 659407867, 1792456423, 4872401723, 13244561065, 36002449669, 97864804714, 266024120301, 723128532146, 1965667148572},
 "Name" -> "Nearest integer to sinh(n).",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000495/b000495.txt\">Table of n, a(n) for n = 0..250</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Terms corrected by _Sean A. Irvine_, Oct 27 2010", "More terms from _Sean A. Irvine_, Nov 14 2010"},
 "MathematicaCode" -> {"Table[Floor[Sinh[n] + 1/2], {n, 0, 50}] (* _T. D. Noe_, Jun 20 2012 *)"},
 "MapleCode" -> {"f := n->round(evalf(sinh(n)));"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Floor[Sinh[n] + 1/2]],
 "LLMComment" -> "Nearest integer to sinh(n), computed by rounding sinh(n) using Floor[x + 1/2].",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 30
|>]
|>