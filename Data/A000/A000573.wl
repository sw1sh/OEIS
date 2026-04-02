<|
 "ID" -> "A000573",
 "FormerIDs" -> {},
 "Revision" -> 27,
 "LastModified" -> "Nov 18 2025 05:42:26",
 "Sequence" -> {4, 56, 6552, 1293216, 420909504, 207624560256, 147174521059584, 143968880078466048, 188237563987982390784, 320510030393570671051776, 695457005987768649183581184, 1888143905499961681708381310976, 6314083806394358817244705266941952, 25655084790196439186603345691314159616},
 "Name" -> "Number of 4 X n normalized Latin rectangles.",
 "Comments" -> {},
 "References" -> {"S. M. Kerawala, The enumeration of the Latin rectangle of depth three by means of a difference equation, Bull. Calcutta Math. Soc., 33 (1941), 119-127."},
 "Links" -> {"Sheng Lin, Xiaoguang Liu and Douglas S. Stones, Gang Wang, <a href=\"/A000573/b000573.txt\">Table of n, K(4,n) for n=4..150</a>", "Peter G. Doyle, <a href=\"https://arxiv.org/abs/math/0703896\">The number of Latin rectangles</a>, arXiv:math/0703896 [math.CO], 2007.", "Brendan D. McKay and Eric Rogoyski, <a href=\"https://doi.org/10.37236/1222\">Latin squares of order 10</a>, Electron. J. Combinatorics, 2 (1995) #N3.", "Douglas Stones, <a href=\"https://code.google.com/archive/p/latinrectangles/downloads\">Doyle's formula for the number of reduced 6xn Latin rectangles</a>.", "Douglas S. Stones, <a href=\"http://combinatoricswiki.org/wiki/Enumeration_of_Latin_Squares_and_Rectangles\">Enumeration Of Latin Squares And Rectangles</a>.", "Douglas S. Stones, <a href=\"https://doi.org/10.37236/487\">The many formulae for the number of Latin rectangles</a>, Electron. J. Combin 17 (2010), A1.", "Douglas S. Stones and Ian M. Wanless, <a href=\"https://doi.org/10.1016/j.jcta.2009.03.019\">Divisors of the number of Latin rectangles</a>, J. Combin. Theory Ser. A 117 (2010), 204-215.", "Rebecca J. Stones, Sheng Lin, Xiaoguang Liu, and Gang Wang, <a href=\"https://doi.org/10.1007/s00373-015-1643-1\">On Computing the Number of Latin Rectangles</a>, Graphs and Combinatorics (2016) 32:1187-1202.", "<a href=\"/index/La#Latin\">Index entries for sequences related to Latin squares and rectangles</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A003170, A001009."},
 "Keywords" -> {"nonn", "nice"},
 "Offset" -> {4, 1},
 "Author" -> "_Brendan McKay_ and Eric Rogoyski",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A001009", "A003170"},
 "LLMComment" -> "Number of 4 X n normalized Latin rectangles; translated directly from the Java implementation (Doyle/Stones algorithm).",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Module[{m = n, g4}, g4[v_List] := (v[[2]] + v[[3]] + v[[4]] + v[[5]])*(v[[2]] + v[[3]] + v[[6]] + v[[7]])*(v[[2]] + v[[4]] + v[[6]] + v[[8]]) - (v[[2]] + v[[3]] + v[[4]] + v[[5]])*(v[[2]] + v[[6]]) - (v[[2]] + v[[3]])*(v[[2]] + v[[4]] + v[[6]] + v[[8]]) + 2*v[[2]] - (v[[2]] + v[[4]])*(v[[2]] + v[[3]] + v[[6]] + v[[7]]); Sum[Module[{a = {a0, a1, a2, a3, a4, a5, a6, a7}, internal}, internal = m!/Times @@ Factorial /@ a; If[OddQ[a[[3]] + a[[4]] + a[[6]] + a[[1]]], internal = -internal]; Do[internal *= With[{b = ReplacePart[a, x + 1 -> a[[x + 1]] - 1]}, g4[b]^a[[x + 1]]], {x, 0, 7}]; internal], {a1, 0, m}, {a2, 0, m - a1}, {a3, 0, m - a1 - a2}, {a4, 0, m - a1 - a2 - a3}, {a5, 0, m - a1 - a2 - a3 - a4}, {a6, 0, m - a1 - a2 - a3 - a4 - a5}, {a7, 0, m - a1 - a2 - a3 - a4 - a5 - a6}, {a0, m - a1 - a2 - a3 - a4 - a5 - a6 - a7, m - a1 - a2 - a3 - a4 - a5 - a6 - a7}]/((m - 1)*(m - 2)*(m - 3))]]
|>