<|
 "ID" -> "A000386",
 "FormerIDs" -> {"M4137", "N1715"},
 "Revision" -> 21,
 "LastModified" -> "Feb 01 2022 00:55:27",
 "Sequence" -> {0, 0, 0, 1, 6, 20, 134, 915, 7324, 65784, 657180, 7223637, 86637650, 1125842556, 15757002706, 236298742375, 3780061394232, 64251145312880, 1156374220457784, 21968796934412649, 439337048505773790, 9225384943965382564, 202945418255342821470},
 "Name" -> "Coefficients of ménage hit polynomials.",
 "Comments" -> {},
 "References" -> {"J. Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 198.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"A diagonal of A058057."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 5},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"max = 22; f[x_, y_] := Sum[n!*((x*y)^n/(1+x*(y-1))^(2*n+1)), {n, 0, max}]; t = MapIndexed[Take[#1, #2[[1]]]&, CoefficientList[Series[f[x, y], {x, 0, max}, {y, 0, max}], {x, y}]]; a[n_] := If[n<3, 0, t[[n+1, n-2]]]; Table[ a[n], {n, 0, max}] (* _Jean-François Alcover_, Feb 08 2016, after _Vladeta Jovovic_ in A058057 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A058057"},
 "PureFunction" -> Function[n, If[n < 3, 0, Module[{max = n + 2, f, t}, f[x_, y_] := Sum[k!*((x*y)^k/(1 + x*(y - 1))^(2*k + 1)), {k, 0, max}]; t = MapIndexed[Take[#1, #2[[1]]] & , CoefficientList[Series[f[x, y], {x, 0, max}, {y, 0, max}], {x, y}]]; t[[n + 1,n - 2]]]]],
 "LLMComment" -> "Computes coefficients of menage hit polynomials by extracting the (n-2)-th coefficient from the n-th row of a generating function expansion involving factorial sums.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 23
|>]
|>