<|
 "ID" -> "A000299",
 "FormerIDs" -> {"M3461", "N1408"},
 "Revision" -> 48,
 "LastModified" -> "Jan 01 2026 15:49:35",
 "Sequence" -> {0, 0, 0, 0, 1, 4, 13, 36, 93, 225, 528, 1198, 2666, 5815, 12517, 26587, 55933, 116564, 241151, 495417, 1011950, 2055892, 4157514, 8371318, 16792066, 33564256, 66875221, 132849983, 263192599, 520087551, 1025295487, 2016745784, 3958608430, 7754810743},
 "Name" -> "Number of n-node rooted trees of height 4.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000299/b000299.txt\">Table of n, a(n) for n = 1..1000</a> (first 200 terms from N. J. A. Sloane)", "F. Harary & R. W. Robinson, <a href=\"/A000108/a000108_18.pdf\">The number of achiral trees</a>, Jnl. Reine Angewandte Mathematik 278 (1975), 322-335. (Annotated scanned copy)", "J. Riordan, <a href=\"https://doi.org/10.1147/rd.45.0473\">The enumeration of trees by height and diameter</a>, IBM J. Res. Dev. 4 (1960), 473-478.", "J. Riordan, <a href=\"/A007401/a007401_8.pdf\">The enumeration of trees by height and diameter</a>, IBM Journal 4 (1960), 473-478. (Annotated scanned copy)", "<a href=\"/index/Ro#rooted\">Index entries for sequences related to rooted trees</a>", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>"},
 "Formulae" -> {"a(n) = A001384(n) - A001383(n). - _Christian G. Bower_"},
 "Examples" -> {},
 "CrossReferences" -> {"Column h=4 of A034781.", "Cf. A001383, A001384."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 6},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"f[n_] := Nest[CoefficientList[Series[Product[1/(1 - x^i)^#[[i]], {i, 1, Length[#]}], {x, 0, 40}], x] &, {1}, n];f[4]-f[3] (* _Geoffrey Critzer_, Aug 01 2013 *)"},
 "MapleCode" -> {"For Maple program see link in A000235."},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A001383", "A001384", "A034781"},
 "LLMComment" -> "Number of n-node rooted trees of height 4; translated directly from the Mathematica code f[4]-f[3].",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, If[n < 1, Missing["NotAvailable"], With[{f = Function[k, Nest[CoefficientList[Series[Product[1/(1 - x^i)^#1[[i]], {i, 1, Length[#1]}], {x, 0, n}], x] & , {1}, k]]}, f[4][[n + 1]] - f[3][[n + 1]]]]]
|>