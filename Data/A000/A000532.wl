<|
 "ID" -> "A000532",
 "FormerIDs" -> {},
 "Revision" -> 78,
 "LastModified" -> "Oct 31 2025 09:23:51",
 "Sequence" -> {1, 1, 2, 8, 86, 1770, 88418, 8934966, 2087813834, 1013346943033, 1111598871478668, 2568944901392936854, 13251059359839620127088, 145194816279817259193401518, 3524171261632305641165676374930, 182653259988707123426135593460533473},
 "Name" -> "Number of Hamiltonian paths from NW to SW corners in an n X n grid.",
 "Comments" -> {"Number of walks reaching each cell exactly once."},
 "References" -> {},
 "Links" -> {"Oliver R. Bellwood, <a href=\"/A000532/b000532.txt\">Table of n, a(n) for n = 1..21</a> (first 18 terms from KeyTo9(AT)Fans, a(19) from Ed Wynn)", "KeyTo9(AT)Fans, <a href=\"https://web.archive.org/web/20150911034408/https://tieba.baidu.com/f?kz=395424512\">Counting paths in a grid</a> - Chinese web page giving the sequence up to 18 items.", "Douglas M. McKenna, <a href=\"http://archive.bridgesmathart.org/2016/bridges2016-119.pdf\">Tendril Motifs for Space-Filling, Half-Domino Curves</a>, in: Bridges Finland Conference Proceedings, 2016, pp. 119-126.", "Douglas M. McKenna, <a href=\"https://archive.bridgesmathart.org/2023/bridges2023-91.html\">Are Maximally Unbalanced Hilbert-Style Square-Filling Curve Motifs a Drawing Medium?</a>, Bridges Conf. Proc.; Math., Art, Music, Architecture, Culture (2023) 91-98."},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Main diagonal of A271592.", "Cf. A181688, A181689, A014524, A014585.", "Cf. A001184, A145157, A120443, A003763, A271507, A007764, A121785, A121789, A384173.", "See also A350148."},
 "Keywords" -> {"nonn", "walk"},
 "Offset" -> {1, 3},
 "Author" -> "_Russ Cox_, Mar 15 1996",
 "Extensions" -> {"More terms from _Zhao Hui Du_, Jul 08 2008", "Edited by _Franklin T. Adams-Watters_, Jul 03 2009", "Name clarified by _Andrew Howroyd_, Apr 10 2016"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A001184", "A003763", "A007764", "A014524", "A014585", "A120443", "A121785", "A121789", "A145157", "A181688", "A181689", "A271507", "A271592", "A350148", "A384173"},
 "LLMComment" -> "Number of Hamiltonian paths from NW to SW corners in an n X n grid; translated from the provided Java backtracking code with its special cases.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Which[n <= 2, 1, n == 3, 2^BitShiftRight[n, 1], n == 4, SeriesCoefficient[(-1 + x)/(-1 + 2*x + 2*x^2 - 2*x^3 + x^4), {x, 0, n - 1}], n == 5, SeriesCoefficient[(1 - 3*x^2 - 2*x^4)/(1 - 11*x^2 - 2*x^6), {x, 0, n - 1}], True, Module[{seen, emptyCol, emptyRow, mark, unmark, validQ, count}, seen = ConstantArray[False, {n + 2, n + 2}]; seen[[1]] = ConstantArray[True, n + 2]; seen[[n + 2]] = ConstantArray[True, n + 2]; Do[seen[[k,1]] = True; seen[[k,n + 2]] = True, {k, 2, n + 1}]; emptyCol = Join[{0}, ConstantArray[n, n]]; emptyRow = Join[{0}, ConstantArray[n, n]]; mark[x_, y_] := Module[{xx = x + 1, yy = y + 1}, If[seen[[yy,xx]], Return[False]]; emptyCol[[x]]--; If[emptyCol[[x]] == 0 && AnyTrue[Range[x + 1, n], emptyCol[[#1]] != 0 & ], emptyCol[[x]]++; Return[False]]; emptyRow[[y]]--; If[emptyRow[[y]] == 0 && AnyTrue[Range[y + 1, n], emptyRow[[#1]] != 0 & ], emptyCol[[x]]++; emptyRow[[y]]++; Return[False]]; seen[[yy,xx]] = True; True]; unmark[x_, y_] := Module[{xx = x + 1, yy = y + 1}, seen[[yy,xx]] = False; emptyRow[[y]]++; emptyCol[[x]]++]; validQ[] := And @@ Join[emptyCol[[2 ;; All]] == ConstantArray[0, n - 1], emptyRow[[2 ;; All]] == ConstantArray[0, n - 1], {emptyCol[[1]] == 0, emptyRow[[1]] == 0}]; count[x_, y_] := Module[{c}, If[ !mark[x, y], Return[0]]; c = If[x == 1 && y == 1, If[validQ[], 1, 0], count[x + 1, y] + count[x - 1, y] + count[x, y + 1] + count[x, y - 1]]; unmark[x, y]; c]; count[1, n]]]]
|>