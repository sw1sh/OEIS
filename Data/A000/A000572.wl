<|
 "ID" -> "A000572",
 "FormerIDs" -> {"M2621", "N1037"},
 "Revision" -> 27,
 "LastModified" -> "Sep 12 2025 13:31:55",
 "Sequence" -> {3, 7, 11, 14, 18, 22, 26, 29, 33, 37, 40, 44, 48, 52, 55, 59, 63, 66, 70, 74, 78, 81, 85, 89, 92, 96, 100, 104, 107, 111, 115, 118, 122, 126, 130, 133, 137, 141, 145, 148, 152, 156, 159, 163, 167, 171, 174, 178, 182, 185, 189, 193, 197, 200, 204, 208, 211, 215, 219},
 "Name" -> "A Beatty sequence: [ n(e+1) ].",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000572/b000572.txt\">Table of n, a(n) for n = 1..1000</a>", "I. G. Connell, <a href=\"http://dx.doi.org/10.4153/CMB-1960-004-2\">Some properties of Beatty sequences II</a>, Canad. Math. Bull., 3 (1960), 17-22.", "<a href=\"/index/Be#Beatty\">Index entries for sequences related to Beatty sequences</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A006594."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _James Sellers_, Feb 19 2001"},
 "MathematicaCode" -> {"Table[Floor[n*(E + 1)], {n, 100}] (* _T. D. Noe_, Jun 20 2012 *)"},
 "MapleCode" -> {"A000572 := proc(n)", "floor(n*(exp(1)+1)) ;", "end proc:", "seq(A000572(n),n=1..50) ;"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A006594"},
 "PureFunction" -> Function[n, Floor[n*(E + 1)]],
 "LLMComment" -> "Beatty sequence floor(n*(e+1)), computed directly using the floor of n times (e+1).",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 59
|>]
|>