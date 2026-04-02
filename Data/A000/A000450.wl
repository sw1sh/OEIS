<|
 "ID" -> "A000450",
 "FormerIDs" -> {"M4709", "N2012"},
 "Revision" -> 23,
 "LastModified" -> "Aug 10 2017 18:21:32",
 "Sequence" -> {1, 10, 50, 385, 3130, 28764, 291900, 3249210, 39367395, 515874470, 7270929806, 109691447395, 1763782644020, 30114243100760, 544123405603800, 10373304279494964, 208092476689208805, 4381794437494059810, 96635643877147885450, 2227562535558247510885},
 "Name" -> "Coefficients of ménage hit polynomials.",
 "Comments" -> {},
 "References" -> {"J. Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 198.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"R. C. Read, <a href=\"/A000684/a000684_1.pdf\">Letter to N. J. A. Sloane, Oct. 29, 1976</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"A diagonal of A058057."},
 "Keywords" -> {"nonn"},
 "Offset" -> {4, 2},
 "Author" -> "_N. J. A. Sloane_, _Simon Plouffe_",
 "Extensions" -> {},
 "MathematicaCode" -> {"max = 23; f[x_, y_] := Sum[n!*((x*y)^n/(1 + x*(y-1))^(2*n+1)), {n, 0, max} ]; t = MapIndexed[Take[#1, #2[[1]]]&, CoefficientList[Series[f[x, y], {x, 0, max}, {y, 0, max}], {x, y}]]; a[n_] := t[[n+1, n-3]]; Table[a[n], {n, 4, max}] (* _Jean-François Alcover_, Feb 08 2016, after _Vladeta Jovovic_ in A058057 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A058057"},
 "PureFunction" -> Function[n, SeriesCoefficient[Sum[k!*((x*y)^k/(1 + x*(y - 1))^(2*k + 1)), {k, 0, n}], {x, 0, n, y, 0, n - 4}]],
 "LLMComment" -> "Coefficients of menage hit polynomials; translated directly from the given Mathematica code extracting t[[n+1,n-3]] from the bivariate series.",
 "SequenceClassification" -> "Combinatorial"
|>