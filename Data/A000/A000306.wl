<|
 "ID" -> "A000306",
 "FormerIDs" -> {"M3552", "N1440"},
 "Revision" -> 39,
 "LastModified" -> "May 19 2023 04:23:04",
 "Sequence" -> {1, 4, 19, 66, 219, 645, 1813, 4802, 12265, 30198, 72396, 169231, 387707, 871989, 1930868, 4215615, 9091410, 19389327, 40944999, 85691893, 177898521, 366614456, 750494796, 1526979694, 3089556090, 6219191608, 12460307373, 24856533408, 49387348955, 97765283686, 192870793594, 379287172272},
 "Name" -> "Number of trees of diameter 8.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Christian Sievers, <a href=\"/A000306/b000306.txt\">Table of n, a(n) for n = 9..4442</a>", "J. Riordan, <a href=\"http://dx.doi.org/10.1147/rd.45.0473\">Enumeration of trees by height and diameter</a>, IBM J. Res. Dev. 4 (1960), 473-478.", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A034853."},
 "Keywords" -> {"nonn"},
 "Offset" -> {9, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Christian Sievers_, May 18 2023"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"sh_euler(p)={my(m=serprec(p,x)-1); x*exp(sum(i=1, m, subst(p+O(x^(1+m\\i)), x, x^i)/i))}\nlista(n)={my(s2=sh_euler(sh_euler(x+O(x*x^n))), s3=sh_euler(s2), s4=sh_euler(s3), r3=s3-s2, r4=s4-s3, t8=r4-r3*s3); Vec(t8)} \\\\ _Christian Sievers_, May 18 2023"}
|>,
 "CrossReferenceIDs" -> {"A034853"},
 "LLMComment" -> "Number of trees of diameter 8; translated from the provided PARI generating-function code using the sh_euler transform.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Module[{m = n - 1, shEuler, s2, s3, s4, r3, r4, t8}, shEuler[p_] := Module[{mm = Exponent[p, x]}, Normal[Series[x*Exp[Sum[Normal[Series[p /. x -> x^i, {x, 0, Quotient[mm, i]}]]/i, {i, 1, mm}]], {x, 0, mm + 1}]]]; s2 = shEuler[shEuler[x + O[x]^(n + 1)]]; s3 = shEuler[s2]; s4 = shEuler[s3]; r3 = Expand[s3 - s2]; r4 = Expand[s4 - s3]; t8 = Expand[r4 - r3*s3]; Coefficient[t8, x, n - 1]]]
|>