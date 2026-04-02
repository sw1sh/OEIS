<|
 "ID" -> "A000160",
 "FormerIDs" -> {"M1835", "N0729"},
 "Revision" -> 15,
 "LastModified" -> "Jun 27 2015 17:50:57",
 "Sequence" -> {1, 2, 8, 21, 48, 99, 186, 330, 556, 895, 1397, 2107, 3097, 4459, 6264, 8644, 11760, 15742, 20790, 27128, 34993, 44664, 56473, 70784, 87995, 108564, 132970, 161828, 195686, 235274, 281349, 334682, 396202, 466849, 547712, 639935, 744716, 863443},
 "Name" -> "Number of partitions into non-integral powers.",
 "Comments" -> {"a(n) counts the solutions to the inequality x_1^(2/3)+x_2^(2/3)+x_3^(2/3)+x_4^(2/3)<=n for any four integers 1<=x_1<=x_2<=x_3<=x_4. - _R. J. Mathar_, Jul 03 2009"},
 "References" -> {"B. K. Agarwala and F. C. Auluck, Statistical mechanics and partitions into non-integral powers of integers, Proc. Camb. Phil. Soc., 47 (1951), 207-216.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"B. K. Agarwala, F. C. Auluck, <a href=\"http://dx.doi.org/10.1017/S0305004100026505\">Statistical mechanics and partitions into non-integral powers of integers</a>, Proc. Camb. Phil. Soc., 47 (1951), 207-216.", "B. K. Agarwala and F. C. Auluck, <a href=\"/A000093/a000093.pdf\">Statistical mechanics and partitions into non-integral powers of integers</a>, Proc. Camb. Phil. Soc., 47 (1951), 207-216. [Annotated scanned copy]"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {4, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Oct 11 2009"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Number of partitions into non-integral powers; translated from the provided Java implementation using exact high-precision cube-root comparison.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Module[{max = Floor[n^(3/2)], x, hp, base}, x = Table[k^(2/3), {k, 1, max}]; hp[k_] := Floor[(3^729*k)^2^(1/3)]; base = Floor[((3^729)^2)^(1/3)]; Count[Flatten[Table[If[x[[a]] + x[[b]] + x[[c]] + x[[d]] <= n && hp[a] + hp[b] + hp[c] + hp[d] <= base*n, 1, 0], {a, 1, max}, {b, a, max}, {c, b, max}, {d, c, max}], 3], 1]]]
|>