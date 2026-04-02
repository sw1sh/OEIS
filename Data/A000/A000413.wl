<|
 "ID" -> "A000413",
 "FormerIDs" -> {"M4367", "N1833"},
 "Revision" -> 39,
 "LastModified" -> "Jul 02 2022 14:53:27",
 "Sequence" -> {1, 7, 19, 57, 81, 251, 437, 691, 739, 1743, 3695, 6619, 8217, 9771, 14771, 15155, 16831, 18805, 26745, 30551, 41755, 46297, 54339, 72359, 86407, 96969, 131059, 344859, 395231, 519963, 607141, 677397, 741509, 893019, 917217, 1288415, 1406811, 1789599, 1827927, 3085785, 3216051, 3444439, 3524869},
 "Name" -> "Let A(n) = #{(i,j,k): i^2 + j^2 + k^2 <= n}, V(n) = (4/3)*Pi*n^(3/2), P(n) = A(n) - V(n); A000092 gives values of n where |P(n)| sets a new record; sequence gives A(A000092(n)).",
 "Comments" -> {"The initial value a(0) = 1 corresponds to an initial A000092(0) = 0 which is the index of a record in the sense that the value P(0) = 0 is larger than all preceding values, because there are none. - _M. F. Hasler_, May 04 2022"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"W. C. Mitchell, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1966-0195834-3\">The number of lattice points in a k-dimensional hypersphere</a>, Math. Comp., 20 (1966), 300-310."},
 "Formulae" -> {"a(n) = A117609(A000092(n)), considering A000092(0) = 0. - _M. F. Hasler_, May 04 2022"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000323, A000036, A000092, A000099, A000223.", "Cf. A117609 (A(n) in name)."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Revised Jun 28 2005", "a(37)-a(42) from _Vincenzo Librandi_, Aug 21 2016"},
 "MathematicaCode" -> {"P[n_] := (s = Sum[SquaresR[3, k], {k, 0, n}]) - Round[(4/3)*Pi*n^(3/2)]; record = 0; A000092 = Reap[For[n = 0, n <= 10^4, n++, If[(p = Abs[P[n]]) > record, record = p; Print[s]; Sow[s]]]][[2, 1]] (* _Jean-François Alcover_, Feb 08 2016, after _M. F. Hasler_ in A000092 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000036", "A000092", "A000099", "A000223", "A000323", "A117609"},
 "LLMComment" -> "Counts lattice points A(m)=Sum_{k=0}^m SquaresR[3,k] at record values of |A(m)-Round[(4/3) Pi m^(3/2)]|; translated from the given Mathematica/Java code.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Module[{target = n + 1, count = 0, record = -1., s = 0, m = 0, dev}, While[True, s += SquaresR[3, m]; dev = Abs[s - Round[(4/3)*Pi*m^(3/2)]]; If[dev > record, record = dev; count++; If[count == target, Return[s]]]; m++]]]
|>