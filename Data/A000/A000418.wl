<|
 "ID" -> "A000418",
 "FormerIDs" -> {"M4408", "N1862"},
 "Revision" -> 27,
 "LastModified" -> "Jul 08 2017 01:15:48",
 "Sequence" -> {0, 0, 0, 0, 0, 0, 0, 1, 7, 34, 136, 487, 1615, 5079, 15349, 45009, 128899, 362266, 1002681, 2740448, 7411408, 19865445, 52840977, 139624510, 366803313, 958696860, 2494322662, 6463281890, 16686206047, 42935345688, 110142163940, 281763465941},
 "Name" -> "Number of n-node rooted trees of height 7.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"N. J. A. Sloane, <a href=\"/A000418/b000418.txt\">Table of n, a(n) for n=1..200</a>", "J. Riordan, <a href=\"http://dx.doi.org/10.1147/rd.45.0473\">Enumeration of trees by height and diameter</a>, IBM J. Res. Dev. 4 (1960), 473-478.", "<a href=\"/index/Ro#rooted\">Index entries for sequences related to rooted trees</a>", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>"},
 "Formulae" -> {"A034824-A034823. - _Christian G. Bower_"},
 "Examples" -> {},
 "CrossReferences" -> {"Column h=7 of A034781."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 9},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"b[n_, i_, k_] := b[n, i, k] = If[n == 0, 1, If[i < 1 || k < 1, 0, Sum[ Binomial[b[i - 1, i - 1, k - 1] + j - 1, j]*b[n - i*j, i - 1, k], {j, 0, n/i}]]]; a[n_] := b[n - 1, n - 1, 7] - b[n - 1, n - 1, 6]; Array[a, 40] (* _Jean-François Alcover_, Feb 08 2016, after _Alois P. Heinz_ in A034781 *)"},
 "MapleCode" -> {"For Maple program see link in A000235."},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A034781"},
 "PureFunction" -> Function[n, Module[{b}, b[n_, i_, k_] := b[n, i, k] = If[n == 0, 1, If[i < 1 || k < 1, 0, Sum[Binomial[b[i - 1, i - 1, k - 1] + j - 1, j]*b[n - i*j, i - 1, k], {j, 0, n/i}]]]; b[n - 1, n - 1, 7] - b[n - 1, n - 1, 6]]],
 "LLMComment" -> "Counts rooted trees on n nodes with height exactly 7, computed as the difference between height-at-most-7 and height-at-most-6 rooted tree counts using a memoized recursive partition function.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 32
|>]
|>