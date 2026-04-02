<|
 "ID" -> "A000804",
 "FormerIDs" -> {"M5375", "N2333"},
 "Revision" -> 38,
 "LastModified" -> "Jun 24 2023 21:48:01",
 "Sequence" -> {1, 1, 2, 6, 24, 120, 265, 579, 1265, 2783, 6208, 13909, 31337, 70985, 161545, 369024, 845825, 1944295, 4480285, 10345391, 23930320, 55435605, 128577253, 298529333, 693718721, 1613210120, 3753680073, 8738534315, 20351593033, 47413960239, 110493496000},
 "Name" -> "Permanent of a certain cyclic n X n (0,1) matrix.",
 "Comments" -> {"a(n) is the number of permutations of [ n ] allowing i->i+j (mod n), j=0..4."},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000804/b000804.txt\">Table of n, a(n) for n = 0..1000</a>", "N. Metropolis et al., <a href=\"http://dx.doi.org/10.1016/S0021-9800(69)80058-X\">Permanents of cyclic (0,1) matrices</a>, J. Combin. Theory, 7 (1969), 291-321.", "H. Minc, <a href=\"http://dx.doi.org/10.4153/CMB-1964-023-3\">Permanents of (0,1)-circulants</a>, Canad. Math. Bull., 7 (1964), 253-263.", "<a href=\"/index/Mat#binmat\">Index entries for sequences related to binary matrices</a>", "<a href=\"/index/Rec#order_11\">Index entries for linear recurrences with constant coefficients</a>, signature (3, 0, -2, -2, -6, 2, 4, 2, 2, -1, -1)."},
 "Formulae" -> {"G.f.: (41*x^15 +64*x^14 -48*x^13 -113*x^12 -213*x^11 -190*x^10 +122*x^9 +158*x^8 +150*x^7 +75*x^6 -60*x^5 -10*x^4 -2*x^3 +x^2 +2*x -1) / (-x^11 -x^10 +2*x^9 +2*x^8 +4*x^7 +2*x^6 -6*x^5 -2*x^4 -2*x^3 +3*x -1)."},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000805.", "Fifth column of triangle A008305. - _Vladeta Jovovic_, Oct 03 2003", "Cf. A260074. - _Alois P. Heinz_, Jul 14 2015"},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Vladeta Jovovic_, Oct 03 2003", "Edited by _Alois P. Heinz_, Dec 18 2010"},
 "MathematicaCode" -> {"a[n_] := If[n<5, n!, ((Table[Which[i+1 == j, 1, i == 11, {-1, -1, 2, 2, 4, 2, -6, -2, -2, 0, 3}[[j]], True, 0], {i, 1, 11}, {j, 1, 11}] // MatrixPower[#, n+6]&).{41, -16, 33, -1, 5, -1, 16, 5, 13, 29, 65}) // First]; Table[a[n], {n, 0, 30}] (* _Jean-François Alcover_, Mar 17 2014, after _Alois P. Heinz_ *)"},
 "MapleCode" -> {"a:= n-> `if`(n<5, n!, (Matrix(11, (i,j)-> if i+1=j then 1 elif i=11 then [-1, -1, 2, 2, 4, 2, -6, -2, -2, 0, 3][j] else 0 fi)^(n+6). <<41, -16, 33, -1, 5, -1, 16, 5, 13, 29, 65>>)[1,1]): seq(a(n), n=0..30);"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000805", "A008305", "A260074"},
 "PureFunction" -> Function[n, Module[{coeffs = {1, 0, -3, 0, 2, 2, -4, -2, -2, 1, 1}, numer = {-1, 2, 1, 0, -10, -60, 75, 150, 158, 122, -190, -213, -113, -48, 64, 41}, terms}, If[n <= 4, n!, terms = Table[If[k <= 4, k!, 0], {k, 0, n}]; Do[terms[[i + 1]] = coeffs[[2]]*terms[[i]] + coeffs[[3]]*terms[[i - 1]] + coeffs[[4]]*terms[[i - 2]] + coeffs[[5]]*terms[[i - 3]] + coeffs[[6]]*terms[[i - 4]] + coeffs[[7]]*terms[[i - 5]] + coeffs[[8]]*terms[[i - 6]] + coeffs[[9]]*terms[[i - 7]] + coeffs[[10]]*terms[[i - 8]] + coeffs[[11]]*terms[[i - 9]], {i, 5, n}]; terms[[n + 1]]]]],
 "LLMComment" -> "Computes the permanent of a cyclic n x n (0,1) matrix; for n>=5 satisfies a linear recurrence derived from the generating function denominator, computed here via the Mathematica recurrence approach",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 31,
 "Errors" -> {"a(5) expected 120 got {'__type': 'Plus', 'value': '-54 - 4*List'}", "a(6) expected 265 got {'__type': 'Plus', 'value': '-30 - 6*List'}", "a(7) expected 579 got {'__type': 'Plus', 'value': '-50 - 3*(10 - 4*List) - 8*List'}", "a(8) expected 1265 got {'__type': 'Plus', 'value': '48 - 3*(-70 - 2*List) + List'}", "a(9) expected 2783 got {'__type': 'Plus', 'value': '19 + 2*(-14 - 4*List) - 3*(10 - 3*(-14 - 4*List) - 2*List) + List'}", "a(10) expected 6208 got {'__type': 'Plus', 'value': '-110 + 2*(-14 - 4*List) + 2*(-70 - 2*List) - 3*(48 - 3*(-70 - 2*List) + List)'}", "a(11) expected 13909 got {'__type': 'Plus', 'value': '-57 - 4*(-14 - 4*List) + 2*(-70 - 2*List) + 2*(10 - 3*(-14 - 4*List) - 2*List) - 3*(19 + 2*(-14 - 4*List) - 3*(10 - 3*(-14 - 4*List) - 2*List) + List)'}", "a(12) expected 31337 got {'__type': 'Plus', 'value': '-40 - 2*(-14 - 4*List) - 4*(-70 - 2*List) + 2*(10 - 3*(-14 - 4*List) - 2*List) + 2*(48 - 3*(-70 - 2*List) + List) - 3*(-110 + 2*(-14 - 4*List) + 2*(-70 - 2*List) - 3*(48 - 3*(-70 - 2*List) + List))'}", "a(13) expected 70985 got {'__type': 'Plus', 'value': '30 - 2*(-14 - 4*List) - 2*(-70 - 2*List) - 4*(10 - 3*(-14 - 4*List) - 2*List) + 2*(48 - 3*(-70 - 2*List) + List) + 2*(19 + 2*(-14 - 4*List) - 3*(10 - 3*(-14 - 4*List) - 2*List) + List) - 3*(-57 - 4*(-14 - 4*List) + 2*(-70 - 2*List) + 2*(10 - 3*(-14 - 4*List) - 2*List) - 3*(19 + 2*(-14 - 4*List) - 3*(10 - 3*(-14 - 4*List) - 2*List) + List))'}", "a(14) expected 161545 got {'__type': 'Plus', 'value': '10 - 2*(-70 - 2*List) - 2*(10 - 3*(-14 - 4*List) - 2*List) - 4*List - 4*(48 - 3*(-70 - 2*List) + List) + 2*(19 + 2*(-14 - 4*List) - 3*(10 - 3*(-14 - 4*List) - 2*List) + List) + 2*(-110 + 2*(-14 - 4*List) + 2*(-70 - 2*List) - 3*(48 - 3*(-70 - 2*List) + List)) - 3*(-40 - 2*(-14 - 4*List) - 4*(-70 - 2*List) + 2*(10 - 3*(-14 - 4*List) - 2*List) + 2*(48 - 3*(-70 - 2*List) + List) - 3*(-110 + 2*(-14 - 4*List) + 2*(-70 - 2*List) - 3*(48 - 3*(-70 - 2*List) + List)))'}"}
|>]
|>