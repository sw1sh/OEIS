<|
 "ID" -> "A000632",
 "FormerIDs" -> {"M1174", "N0451"},
 "Revision" -> 40,
 "LastModified" -> "Feb 05 2025 10:12:54",
 "Sequence" -> {1, 2, 4, 9, 20, 45, 105, 249, 599, 1463, 3614, 9016, 22695, 57564, 146985, 377555, 974924, 2529308, 6589734, 17234114, 45228343, 119069228, 314368027, 832193902, 2208347917, 5873364623, 15653499416, 41800070483, 111821751649},
 "Name" -> "Number of esters with n carbon atoms up to structural isomerism.",
 "Comments" -> {},
 "References" -> {"J. L. Faulon, D. Visco and D. Roe, Enumerating Molecules, In: Reviews in Computational Chemistry Vol. 21, Ed. K. Lipkowitz, Wiley-VCH, 2005.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Herman Jamke (hermanjamke(AT)fastmail.fm), Feb 24 2008, <a href=\"/A000632/b000632.txt\">Table of n, a(n) for n = 2..99</a>", "J. L. Faulon, D. Visco and D. Roe, <a href=\"https://doi.org/10.1002/0471720895.ch3\">Enumerating Molecules</a>, In: Reviews in Computational Chemistry Vol. 21, Ed. K. Lipkowitz, Wiley-VCH, 2005.", "H. R. Henze and C. M. Blair, <a href=\"http://dx.doi.org/10.1021/ja01316a050\">The number of structural isomers of the more important types of aliphatic compounds</a>, J. Amer. Chem. Soc., 56 (1) (1934), 157-157.", "H. R. Henze and C. M. Blair, <a href=\"/A000632/a000632.pdf\">The number of structural isomers of the more important types of aliphatic compounds</a>, J. Amer. Chem. Soc., 56 (1) (1934), 157-157. (Annotated scanned copy)", "R. C. Read, <a href=\"/A000598/a000598.pdf\">The Enumeration of Acyclic Chemical Compounds</a>, pp. 25-61 of A. T. Balaban, ed., Chemical Applications of Graph Theory, Ac. Press, 1976. [Annotated scanned copy] See p. 28.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Ester\">Ester</a>."},
 "Formulae" -> {"G.f.: A(x)=x*B(x)*(B(x)-1), where B(x) = g.f. for A000598. - Herman Jamke (hermanjamke(AT)fastmail.fm), Feb 24 2008"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {2, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from Herman Jamke (hermanjamke(AT)fastmail.fm), Feb 24 2008", "Name clarified by _Sean A. Irvine_, Feb 01 2025"},
 "MathematicaCode" -> {"terms = 29; (* B = g.f. for A000625 *) B[_] = 0; Do[B[x_] = 1 + (1/6)*x*(B[x]^3 + 3*B[x]*B[x^2] + 2*B[x^3]) + O[x]^(terms+2) // Normal, terms+2];", "A[x_] = 1*x*B[x]*(B[x] - 1) + O[x]^(terms+2);", "Drop[CoefficientList[A[x], x], 2] (* _Jean-François Alcover_, Jan 10 2018 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Module[{terms = n + 2, B}, B[_] = 0; Do[B[x_] = Normal[1 + (1/6)*x*(B[x]^3 + 3*B[x]*B[x^2] + 2*B[x^3]) + O[x]^(terms + 2)], {terms + 2}]; Coefficient[x*B[x]*(B[x] - 1) + O[x]^(terms + 2), x, n]]],
 "LLMComment" -> "Counts esters with n carbon atoms up to structural isomerism, computed via the generating function A(x) = x*B(x)*(B(x)-1) where B(x) is the g.f. for alkyl groups (A000598), iteratively solved.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 29
|>]
|>