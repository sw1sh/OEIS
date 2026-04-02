<|
 "ID" -> "A000429",
 "FormerIDs" -> {"M4525", "N1918"},
 "Revision" -> 32,
 "LastModified" -> "Jul 08 2017 03:15:58",
 "Sequence" -> {0, 0, 0, 0, 0, 0, 0, 0, 1, 8, 43, 188, 728, 2593, 8706, 27961, 86802, 262348, 776126, 2256418, 6466614, 18311915, 51334232, 142673720, 393611872, 1078955836, 2941029334, 7977065816, 21541492856, 57942770689, 155304829763, 414934057486},
 "Name" -> "Number of n-node rooted trees of height 8.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"N. J. A. Sloane, <a href=\"/A000429/b000429.txt\">Table of n, a(n) for n=1..200</a>", "J. Riordan, <a href=\"http://dx.doi.org/10.1147/rd.45.0473\">Enumeration of trees by height and diameter</a>, IBM J. Res. Dev. 4 (1960), 473-478.", "<a href=\"/index/Ro#rooted\">Index entries for sequences related to rooted trees</a>", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>"},
 "Formulae" -> {"a(n) = A034825(n) - A034824(n). - _Christian G. Bower_"},
 "Examples" -> {},
 "CrossReferences" -> {"Column h=8 of A034781."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 10},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"b[n_, i_, k_] := b[n, i, k] = If[n == 0, 1, If[i < 1 || k < 1, 0, Sum[ Binomial[b[i - 1, i - 1, k - 1] + j - 1, j]*b[n - i*j, i - 1, k], {j, 0, n/i}]]]; a[n_] := b[n - 1, n - 1, 8] - b[n - 1, n - 1, 7]; Array[a, 40] (* _Jean-François Alcover_, Feb 08 2016, after _Alois P. Heinz_ in A034781 *)"},
 "MapleCode" -> {"For Maple program see link in A000235."},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A034781"},
 "PureFunction" -> Function[n, Module[{b}, b[n_, i_, k_] := b[n, i, k] = If[n == 0, 1, If[i < 1 || k < 1, 0, Sum[Binomial[b[i - 1, i - 1, k - 1] + j - 1, j]*b[n - i*j, i - 1, k], {j, 0, n/i}]]]; b[n - 1, n - 1, 8] - b[n - 1, n - 1, 7]]],
 "LLMComment" -> "Counts n-node rooted trees of height exactly 8, computed as the difference between rooted trees of height at most 8 and height at most 7 using a memoized recursive partition function.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 32
|>]
|>