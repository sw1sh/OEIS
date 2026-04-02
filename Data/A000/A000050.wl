<|
 "ID" -> "A000050",
 "FormerIDs" -> {"M0715", "N0265"},
 "Revision" -> 47,
 "LastModified" -> "Jan 30 2026 06:34:37",
 "Sequence" -> {1, 2, 3, 5, 9, 16, 29, 54, 97, 180, 337, 633, 1197, 2280, 4357, 8363, 16096, 31064, 60108, 116555, 226419, 440616, 858696, 1675603, 3273643, 6402706, 12534812, 24561934, 48168461, 94534626, 185661958, 364869032, 717484560, 1411667114, 2778945873, 5473203125},
 "Name" -> "Number of positive integers <= 2^n of form x^2 + y^2.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Seth A. Troisi, <a href=\"/A000050/b000050.txt\">Table of n, a(n) for n = 0..60</a> (terms 0..35 from N. J. A. Sloane)", "P. Moree and H. J. J. te Riele, <a href=\"https://arxiv.org/abs/math/0204332\">The hexagonal versus the square lattice</a>, arXiv:math/0204332 [math.NT], 2002.", "P. Moree and H. J. J. te Riele, <a href=\"https://doi.org/10.1090/S0025-5718-03-01556-4\">The hexagonal versus the square lattice</a>, Math. Comp. 73 (2004), no. 245, 451-473.", "D. Shanks and L. P. Schmid, <a href=\"https://doi.org/10.1090/S0025-5718-1966-0210678-1\">Variations on a theorem of Landau. Part I</a>, Math. Comp., 20 (1966), 551-569.", "Seth A. Troisi, <a href=\"https://github.com/sethtroisi/OEIS/tree/main/A000050\">C++ program</a>", "<a href=\"/index/Qua#quadpop\">Index entries for sequences related to populations of quadratic forms</a>"},
 "Formulae" -> {"a(n) = A102548(2^n). - _Andrei Zabolotskii_, Jan 30 2026"},
 "Examples" -> {"There are 5 integers <= 2^3 of the form x^2 + y^2. The five (x,y) pairs (x <= y) are (0,1), (1,1), (0,2), (1,2), (2,2) and give the integers 1, 2, 4, 5, 8, respectively. So a(3) = 5. - _Seth A. Troisi_, Apr 27 2022"},
 "CrossReferences" -> {"Cf. A001481, A102548."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"(* This program is not suitable for a large number of terms *) a[0] = 1; a[n_] := a[n] = (For[cnt = 0; k = 2^(n-1)+1, k <= 2^n, k++, If[SquaresR[2, k] > 0, cnt++]]; cnt + a[n-1]); Table[Print[\"a(\", n, \") = \", a[n]]; a[n], {n, 0, 26}] (* _Jean-François Alcover_, Mar 20 2014 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"isqrt = a000196\nissquare = a010052\na000050 n = foldl f 0 [1..2^n]\nwhere f i j = if a000050' j > 0 then i + 1 else i\na000050' k = foldl f 0 (h k)\nwhere f i y = g y + i\nwhere g y = issquare (k - y^2)\nh k = [0..isqrt k]\n-- _James Spahlinger_, Oct 09 2012"}
|>,
 "CrossReferenceIDs" -> {"A001481", "A102548"},
 "FormattedWLCode" -> <|
 "Table" -> {HoldForm[a[0] = 1; a[n_] := a[n] = (For[cnt = 0; k = 2^(n - 1) + 1, k <= 2^n, k++, If[SquaresR[2, k] > 0, cnt++]]; cnt + a[n - 1]); Table[Print["a(", n, ") = ", a[n]]; a[n], {n, 0, 26}]]}
|>,
 "PureFunction" -> Function[n, Count[Range[2^n], k_ /; SquaresR[2, k] > 0]],
 "LLMComment" -> "Counts the number of positive integers k <= 2^n that can be represented as a sum of two squares using the SquaresR function.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> $Aborted
|>