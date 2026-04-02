<|
 "ID" -> "A000536",
 "FormerIDs" -> {"M5152", "N2236"},
 "Revision" -> 30,
 "LastModified" -> "Jan 03 2026 15:45:21",
 "Sequence" -> {24, 240, 2520, 26880, 304080, 3671136, 47391120, 653463360, 9603708840, 150046937040, 2485510331304, 43536519673920, 804343214307360, 15636586027419840, 319143375070100640, 6824486562845878656, 152599994618389811640, 3561710724832153990320, 86627571138529803385080, 2192153071078356814538880, 57633178354598014299807984, 1572073330365520093029415200, 44434609885866805678475703600, 1299879247128621094998213278400, 39312834919322919649653205283400, 1227895179113516869799082638629776, 39569125440836907870479047149487560, 1314368274045259508166257769617810880, 44963797526832537006635800892057862720, 1582832153412276057834241761650127323520},
 "Name" -> "Number of 3-line Latin rectangles.",
 "Comments" -> {},
 "References" -> {"J. Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 210.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Roger B. Eggleton, <a href=\"https://doi.org/10.1155/2015/216475\">Maximal Midpoint-Free Subsets of Integers</a>, International Journal of Combinatorics Volume 2015, Article ID 216475, 14 pages.", "<a href=\"/index/La#Latin\">Index entries for sequences related to Latin squares and rectangles</a>"},
 "Formulae" -> {"Let K(0,0)=1; K(n,0)=n*K(n-1,0)+(-1)^n, n>0; and j*K(n,j)=n*(n+1-2*j)*K(n-1,j-1)+n*(n-1)*K(n-2,j-1), j>0. Sequence is a(n)=K(n,2). - _Sean A. Irvine_, Nov 15 2010"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {4, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Nov 15 2010"},
 "MathematicaCode" -> {"K[0, 0] = 1; K[n_, 0] := K[n, 0] = n*K[n-1, 0] + (-1)^n; K[n_, j_] := K[n, j] = (1/j)(n*(n+1-2*j)*K[n-1, j-1] + n*(n-1)*K[n-2, j-1]); a[n_] := K[n, 2]; Table[a[n], {n, 4, 33}] (* _Jean-François Alcover_, Feb 09 2016, after _Sean A. Irvine_ *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Module[{K}, K[0, 0] = 1; K[nn_, 0] := K[nn, 0] = nn*K[nn - 1, 0] + (-1)^nn; K[nn_, j_] := K[nn, j] = (1/j)*(nn*(nn + 1 - 2*j)*K[nn - 1, j - 1] + nn*(nn - 1)*K[nn - 2, j - 1]); K[n, 2]]],
 "LLMComment" -> "Counts 3-line Latin rectangles of order n using a recursive formula for K(n,j) with K(n,2) giving the result.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 30
|>]
|>