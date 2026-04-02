<|
 "ID" -> "A000158",
 "FormerIDs" -> {"M1830", "N0726"},
 "Revision" -> 16,
 "LastModified" -> "Jun 27 2015 17:50:28",
 "Sequence" -> {1, 2, 8, 19, 41, 78, 134, 218, 339, 506, 730, 1023, 1397, 1884, 2477, 3218, 4118, 5192, 6486, 8010, 9795, 11888, 14302, 17066, 20256, 23889, 27999, 32637, 37863, 43695, 50218, 57495, 65545, 74431, 84257, 95030, 106840, 119799, 133941, 149311, 166071},
 "Name" -> "Number of partitions into non-integral powers.",
 "Comments" -> {"a(n) counts the solutions to the inequality x_1^(2/3)+x_2^(2/3)+x_3^(2/3)<=n for any three integers 1<=x_1<=x_2<=x_3. - _R. J. Mathar_, Jul 03 2009"},
 "References" -> {"B. K. Agarwala and F. C. Auluck, Statistical mechanics and partitions into non-integral powers of integers, Proc. Camb. Phil. Soc., 47 (1951), 207-216.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"B. K. Agarwala, F. C. Auluck, <a href=\"http://dx.doi.org/10.1017/S0305004100026505\">Statistical mechanics and partitions into non-integral powers of integers</a>, Proc. Camb. Phil. Soc., 47 (1951), 207-216.", "B. K. Agarwala and F. C. Auluck, <a href=\"/A000093/a000093.pdf\">Statistical mechanics and partitions into non-integral powers of integers</a>, Proc. Camb. Phil. Soc., 47 (1951), 207-216. [Annotated scanned copy]"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000148, A000160, A000234. - _R. J. Mathar_, Jul 03 2009"},
 "Keywords" -> {"nonn"},
 "Offset" -> {3, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Oct 11 2009"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000148", "A000160", "A000234"},
 "LLMComment" -> "Number of partitions of n into three non-integral 2/3 powers; translated from the provided Java triple-loop counting algorithm.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Module[{max = Floor[n^(3/2)], vals}, vals = N[Range[max]^(2/3), 50]; Count[Subsets[Range[max], {3}, Multiset -> True], {a_, b_, c_} /; vals[[a]] + vals[[b]] + vals[[c]] <= n]]]
|>