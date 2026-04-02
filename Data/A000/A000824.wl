<|
 "ID" -> "A000824",
 "FormerIDs" -> {"M4917", "N2110"},
 "Revision" -> 27,
 "LastModified" -> "Dec 08 2023 12:06:03",
 "Sequence" -> {13, 237, 356026, 2932175712336, 412646680050205587085305856, 16346619102569481158480824333166611354489546429742186496},
 "Name" -> "Number of switching networks (see Harrison reference for precise definition).",
 "Comments" -> {"Number of equivalence classes with complementation of n variables on the domain and symmetric group of 3 variables operating on the range. - _Sean A. Irvine_, Jul 11 2011"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"M. A. Harrison, <a href=\"https://doi.org/10.1016/0016-0032(63)90456-3\">On the number of classes of switching networks</a>, J. Franklin Instit., 276 (1963), 313-327.", "<a href=\"/index/Sw#switching\">Index entries for sequences related to switching networks</a>"},
 "Formulae" -> {"Let b_n(r,s) = (2^(r*2^n) + (2^n-1)*2^(s*2^(n-1)))/2^n. Then, a(n) = (b_n(3,3) + 3*b(2,3) + 2*b(1,1))/6. - _Sean A. Irvine_, Jul 11 2011"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Jul 10 2011"},
 "MathematicaCode" -> {"b[n_, r_, s_] := (2^(r*2^n) + (2^n - 1)*2^(s*2^(n - 1)))/2^n; a[n_] := (b[n, 3, 3] + 3*b[n, 2, 3] + 2*b[n, 1, 1])/6;Table[a[n],{n,6}] (* _James C. McMahon_, Dec 07 2023 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, With[{b = Function[{nn, r, s}, (2^(r*2^nn) + (2^nn - 1)*2^(s*2^(nn - 1)))/2^nn]}, (b[n, 3, 3] + 3*b[n, 2, 3] + 2*b[n, 1, 1])/6]],
 "LLMComment" -> "Counts switching networks using a Burnside-type formula involving powers of 2; the PureFunction directly implements the closed-form formula with helper b[n,r,s].",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 6
|>]
|>