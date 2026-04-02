<|
 "ID" -> "A000451",
 "FormerIDs" -> {},
 "Revision" -> 13,
 "LastModified" -> "Feb 01 2022 00:57:30",
 "Sequence" -> {0, 9, 41, 81, 146, 194, 306, 369, 425, 594, 689, 866, 1109, 1154, 1154, 1361, 1634, 1781, 1889, 2141, 2609, 2609, 3366, 3366, 3449, 3449, 3506, 4241, 4289, 4826, 5066, 5381, 5561, 5561, 6254, 7229, 7829, 8069, 8069, 8126, 8609, 8774, 8774},
 "Name" -> "Smallest number that is the sum of 3 squares in at least n ways.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000451/b000451.txt\">Table of n, a(n) for n = 1..200</a>", "<a href=\"/index/Su#ssq\">Index entries for sequences related to sums of squares</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"nn = 100; lim = nn^2; t = Table[0, {lim}]; Do[k = x^2 + y^2 + z^2; If[0 < k <= lim, t[[k]]++], {x, 0, nn}, {y, x, nn}, {z, y, nn}]; u = Union[t]; c = Complement[Range[u[[-1]]], u]; If[c == {}, mx = u[[-1]], mx = c[[1]] - 1]; Join[{0}, Flatten[Table[Position[t, _?(# >= n &), 1, 1], {n, 2, mx}]]] (* _T. D. Noe_, Jun 20 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Smallest number that is the sum of 3 squares in at least n ways; translated from the given Mathematica enumeration over x<=y<=z.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, If[n == 1, 0, First[FirstPosition[Table[Count[Tuples[Range[0, Floor[Sqrt[k]]], 3], {x_, y_, z_} /; x <= y <= z && x^2 + y^2 + z^2 == k], {k, 1, 2000}], _?(#1 >= n & )]]]]
|>