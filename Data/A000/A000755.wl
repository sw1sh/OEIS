<|
 "ID" -> "A000755",
 "FormerIDs" -> {"M1997", "N0788"},
 "Revision" -> 47,
 "LastModified" -> "Feb 08 2026 13:48:56",
 "Sequence" -> {0, 1, 2, 11, 32, 50, 132, 380, 368, 1135, 1120, 4348, 3622, 10568, 30634, 46304, 55576, 152210, 258176},
 "Name" -> "No-3-in-line problem on n X n grid: total number of ways of placing 2n points on n X n grid so no 3 are in a line. No symmetries are taken into account.",
 "Comments" -> {"This means no three on any line, not just lines in the X or Y directions."},
 "References" -> {"M. A. Adena, D. A. Holton and P. A. Kelly, Some thoughts on the no-three-in-line problem, pp. 6-17 of Combinatorial Mathematics (Proceedings 2nd Australian Conf.), Lect. Notes Math. 403, 1974.", "R. K. Guy, Unsolved combinatorial problems, pp. 121-127 of D. J. A. Welsh, editor, Combinatorial Mathematics and Its Applications. Academic Press, NY, 1971.", "R. K. Guy and P. A. Kelly, The No-Three-Line Problem. Research Paper 33, Department of Mathematics, Univ. of Calgary, Calgary, Alberta, 1968. Condensed version in Canad. Math. Bull. Vol. 11, pp. 527-531, 1968.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Benjamin Chaffin, <a href=\"http://wso.williams.edu/~bchaffin/no_three_in_line/index.htm\">No-Three-In-Line Problem</a>.", "Achim Flammenkamp, <a href=\"http://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html\">Progress in the no-three-in-line problem</a>", "Achim Flammenkamp, <a href=\"http://wwwhomes.uni-bielefeld.de/achim/no3in/table_old.txt\">Solutions of the no-three-in-line problem</a>", "Achim Flammenkamp, <a href=\"http://wwwhomes.uni-bielefeld.de/achim/no3in/table.txt\">Solutions of the no-three-in-line problem</a>", "M. Gardner, R. L. Graham, M. Meierruth, R. Jacobson, <a href=\"/A000755/a000755_3.pdf\">Correspondence, 1976</a>", "R. K. Guy and P. A. Kelly, <a href=\"/A000755/a000755_1.pdf\">The No-Three-Line Problem</a>, Research Paper 33, Department of Mathematics, Univ. of Calgary, Calgary, Alberta, 1968. [Annotated scanned copy]", "R. K. Guy and P. A. Kelly, <a href=\"/A000755/a000755_2.pdf\">The No-Three-Line Problem</a>, condensed version in Canad. Math. Bull. Vol. 11, pp. 527-531, 1968. [Annotated scanned copy]", "R. K. Guy, P. A. Kelly, N. J. A. Sloane, <a href=\"/A000755/a000755.pdf\">Correspondence, 1968-1971</a>", "Mitchell Riley, <a href=\"https://github.com/mvr/no-three-in-line\">C++/Cuda program</a> (github)"},
 "Formulae" -> {},
 "Examples" -> {"a(3) = 2:", "X X o ... o X X", "X o X ... X o X", "o X X ... X X o"},
 "CrossReferences" -> {"Cf. A000769 (inequivalent solutions)."},
 "Keywords" -> {"nonn", "nice", "more"},
 "Offset" -> {1, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from the _Achim Flammenkamp_ web site, May 24 2005", "a(17) and a(18) from _Benjamin Chaffin_, Apr 05 2006", "Minor edits from _N. J. A. Sloane_, May 25 2010", "a(19) from _Mitchell Riley_, Feb 02 2026"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000769"},
 "LLMComment" -> "Counts total ways to place 2n non-collinear points on an n X n grid (no 3 in a line); no closed form is known and values are computed by exhaustive search.",
 "SequenceClassification" -> "Combinatorial"
|>