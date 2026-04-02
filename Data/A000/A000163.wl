<|
 "ID" -> "A000163",
 "FormerIDs" -> {"M1852", "N0732"},
 "Revision" -> 19,
 "LastModified" -> "Feb 09 2016 07:39:08",
 "Sequence" -> {2, 8, 34, 136, 538, 2080, 7970, 30224, 113874, 426520, 1590338, 5906640, 21866794, 80725280, 297292610, 1092539736, 4007553922, 14675748416, 53663197698, 195962433328, 714734393378, 2603994002280, 9477643739746, 34463730424720},
 "Name" -> "Series-parallel numbers.",
 "Comments" -> {},
 "References" -> {"J. Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 142.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Sean A. Irvine, <a href=\"/A000163/b000163.txt\">Table of n, a(n) for n = 2..500</a>"},
 "Formulae" -> {"G.f.: 2*(1+S)/(1-S)^3, where S = g.f. for A000084. [_Sean A. Irvine_, Oct 14 2009]"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {2, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Oct 14 2009"},
 "MathematicaCode" -> {"n = 25; s = 1/(1 - x) + O[x]^(n + 1); Do[s = s/(1 - x^k)^Coefficient[s, x^k] + O[x]^(n + 1), {k, 2, n}] ; S = s - 1; CoefficientList[2*(1 + S)/(1 - S)^3 + O[x]^n, x] (* _Jean-François Alcover_, Feb 09 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Series-parallel numbers defined via a g.f. involving A000084 (series-parallel networks); no simple closed form exists as it requires iterative computation of a generating function.",
 "SequenceClassification" -> "Combinatorial"
|>