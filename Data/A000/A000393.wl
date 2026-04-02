<|
 "ID" -> "A000393",
 "FormerIDs" -> {"M4170", "N1736"},
 "Revision" -> 29,
 "LastModified" -> "Jul 08 2017 01:25:12",
 "Sequence" -> {0, 0, 0, 0, 0, 0, 1, 6, 26, 94, 308, 941, 2744, 7722, 21166, 56809, 149971, 390517, 1005491, 2564164, 6485901, 16289602, 40659669, 100934017, 249343899, 613286048, 1502515487, 3667953650, 8925161513, 21652815724, 52387028291},
 "Name" -> "Number of n-node rooted trees of height 6.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"N. J. A. Sloane, <a href=\"/A000393/b000393.txt\">Table of n, a(n) for n=1..200</a>", "J. Riordan, <a href=\"http://dx.doi.org/10.1147/rd.45.0473\">Enumeration of trees by height and diameter</a>, IBM J. Res. Dev. 4 (1960), 473-478.", "<a href=\"/index/Ro#rooted\">Index entries for sequences related to rooted trees</a>", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>"},
 "Formulae" -> {"A034823-A001385. - _Christian G. Bower_"},
 "Examples" -> {},
 "CrossReferences" -> {"Column h=6 of A034781."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 8},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"f[n_] := Nest[CoefficientList[Series[Product[1/(1 - x^i)^#[[i]], {i, 1, Length[#]}], {x, 0, 40}], x] &, {1}, n];f[6]-f[5] (* _Geoffrey Critzer_, Aug 01 2013 *)"},
 "MapleCode" -> {"For Maple program see link in A000235."},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A034781"},
 "PureFunction" -> Function[n, Module[{f, r6, r5}, f[k_] := Nest[CoefficientList[Series[Product[1/(1 - x^i)^#1[[i]], {i, 1, Length[#1]}], {x, 0, n + 5}], x] & , {1}, k]; r6 = f[6]; r5 = f[5]; If[n > Length[r6] || n < 1, 0, r6[[n]] - If[n > Length[r5], 0, r5[[n]]]]]],
 "LLMComment" -> "Counts rooted trees of height exactly 6 by subtracting counts of height<=5 trees from height<=6 trees, using nested partition generating functions.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 31
|>]
|>