<|
 "ID" -> "A000553",
 "FormerIDs" -> {"M5378", "N2335"},
 "Revision" -> 31,
 "LastModified" -> "Dec 19 2021 09:37:24",
 "Sequence" -> {120, 2520, 43680, 757680, 13747104, 264181680, 5395040640, 117080049240, 2696387899920, 65774992411128, 1695845836077120, 46110625382246880, 1319345179723609920, 39640903618873667040, 1248193457738661143808},
 "Name" -> "Number of labeled rooted trees of height 4 with n nodes.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"J. Riordan, <a href=\"http://dx.doi.org/10.1147/rd.45.0473\">Enumeration of trees by height and diameter</a>, IBM J. Res. Dev. 4 (1960), 473-478.", "<a href=\"/index/Ro#rooted\">Index entries for sequences related to rooted trees</a>", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>"},
 "Formulae" -> {"E.g.f.: x*(exp(x*exp(x*exp(x*exp(x)))) - exp(x*exp(x*exp(x)))). - _Vladeta Jovovic_, Jan 29 2008"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {5, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Paul Zimmermann_, Mar 15 1996"},
 "MathematicaCode" -> {"egf = x*(Exp[x*Exp[x*Exp[x*Exp[x]]]] - Exp[x*Exp[x*Exp[x]]]); a[n_] := SeriesCoefficient[egf, {x, 0, n}]*n!; Table[a[n], {n, 5, 19}] (* _Jean-François Alcover_, Jan 17 2014, after _Vladeta Jovovic_ *)"},
 "MapleCode" -> {"ht := proc(m) local i; [ T0,{seq(T.i=Prod(Z,Set(T.(i+1))),i=0..m-1),T.m=Z},labeled ] end: M[ 5378 ] := n -> count(ht(4),size=n)-count(ht(3),size=n): seq(M[ 5378 ](n), n=5..19);"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, SeriesCoefficient[x*(Exp[x*Exp[x*Exp[x*Exp[x]]]] - Exp[x*Exp[x*Exp[x]]]), {x, 0, n}]*n!],
 "LLMComment" -> "Counts labeled rooted trees of height exactly 4 with n nodes; computed via the e.g.f. x*(exp(x*exp(x*exp(x*exp(x)))) - exp(x*exp(x*exp(x)))) by extracting the n-th series coefficient and multiplying by n!.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 15
|>]
|>