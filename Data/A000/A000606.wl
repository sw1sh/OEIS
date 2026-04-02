<|
 "ID" -> "A000606",
 "FormerIDs" -> {"M3294", "N1329"},
 "Revision" -> 38,
 "LastModified" -> "Feb 01 2022 01:04:15",
 "Sequence" -> {1, 4, 7, 8, 11, 17, 20, 20, 23, 29, 35, 38, 39, 45, 51, 51, 54, 63, 69, 72, 78, 84, 87, 87, 90, 99, 111, 115, 115, 127, 133, 133, 136, 142, 151, 157, 163, 169, 178, 178, 184, 199, 205, 208, 211, 223, 229, 229, 230, 239, 254, 260, 266, 278, 290, 290, 296},
 "Name" -> "Number of nonnegative solutions to x^2 + y^2 + z^2 <= n.",
 "Comments" -> {},
 "References" -> {"H. Gupta, A Table of Values of N_3(t), Proc. National Institute of Sciences of India, 13 (1947), 35-63.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000606/b000606.txt\">Table of n, a(n) for n = 0..1000</a>"},
 "Formulae" -> {"G.f.: (1/(1 - x))*(Sum_{k>=0} x^(k^2))^3. - _Ilya Gutkovskiy_, Mar 14 2017"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000604, A117609.", "Cf. A002102 (first differences)."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Dec 01 2010"},
 "MathematicaCode" -> {"nn = 50; t = Table[0, {nn}]; Do[d = x^2 + y^2 + z^2; If[0 < d <= nn, t[[d]]++], {x, 0, nn}, {y, 0, nn}, {z, 0, nn}]; Accumulate[Join[{1}, t]] (* _T. D. Noe_, Apr 01 2013 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Python" -> {"for n in range(99):\nk = 0\nfor x in range(99):\ns = x*x\nif s > n: break\nfor y in range(99):\nsy = s + y*y\nif sy > n: break\nfor z in range(99):\nsz = sy + z*z\nif sz > n: break\nk += 1\nprint(str(k), end=',')\n# _Alex Ratushnyak_, Apr 01 2013"}
|>,
 "CrossReferenceIDs" -> {"A000604", "A002102", "A117609"},
 "PureFunction" -> Function[n, Count[Flatten[Table[x^2 + y^2 + z^2, {x, 0, Floor[Sqrt[n]]}, {y, 0, Floor[Sqrt[n]]}, {z, 0, Floor[Sqrt[n]]}], 2], _?(#1 <= n & )]],
 "LLMComment" -> "Number of nonnegative solutions to x^2 + y^2 + z^2 <= n; translated from the Mathematica brute-force enumeration code.",
 "SequenceClassification" -> "Combinatorial"
|>