<|"ID" -> "A000951", "Sequence" -> {1, 3, 16, 125, 1296, 16087, 229384, 
   3687609, 66025360, 1303751051, 28151798544, 659841763957, 16681231615816, 
   452357366282655, 13095632549137576, 403040561722348913, 
   13138626717852194976, 452179922268565180819, 16381932383826669204640}, 
 "Name" -> "Number of forests with n nodes and height at most 4.", 
 "Comments" -> {}, "References" -> {"N. J. A. Sloane, A Handbook of Integer \
Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane \
and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, \
1995 (includes this sequence)."}, 
 "Links" -> {"T. D. Noe, <a href=\"/A000951/b000951.txt\">Table of n, a(n) \
for n = 1..100</a>", "John Riordan, <a \
href=\"https://doi.org/10.1016/S0021-9800(68)80033-X\">Forests of labeled \
trees</a>, J. Combin. Theory, 5 (1968), 90-103."}, 
 "Formulae" -> {"E.g.f.: exp(x*exp(x*exp(x*exp(x*exp(x)))))."}, 
 "Examples" -> {}, "CrossReferences" -> 
  {"Cf. A000248, A000949, A000950, A052512-A052514.", 
   "Column k=4 of A210725. - _Alois P. Heinz_, Mar 15 2013"}, 
 "Keywords" -> {"nonn"}, "Offset" -> {1, 2}, "Author" -> "_N. J. A. Sloane_", 
 "Extensions" -> {"More terms from _Vladeta Jovovic_, Apr 07 2001"}, 
 "MathematicaCode" -> {"nn = 20; Range[0, nn]! \
CoefficientList[Series[Exp[x*Exp[x*Exp[x*Exp[x*Exp[x]]]]], {x, 0, nn}], x] (* \
_T. D. Noe_, Jun 21 2012 *)"}, "MapleCode" -> {}, "OtherCode" -> <||>, 
 "FormerIDs" -> {"M3026", "N1226", "#21", "May", "19", "2024", "14:03:23"}, 
 "CrossReferenceIDs" -> {"A000248", "A000949", "A000950", "A052512", 
   "A052514", "A210725"}|>
