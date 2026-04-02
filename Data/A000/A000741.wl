<|
 "ID" -> "A000741",
 "FormerIDs" -> {"M2531", "N0999"},
 "Revision" -> 53,
 "LastModified" -> "Nov 26 2025 15:59:31",
 "Sequence" -> {0, 0, 1, 3, 6, 9, 15, 18, 27, 30, 45, 42, 66, 63, 84, 84, 120, 99, 153, 132, 174, 165, 231, 180, 270, 234, 297, 270, 378, 276, 435, 360, 450, 408, 540, 414, 630, 513, 636, 552, 780, 558, 861, 690, 828, 759, 1035, 744, 1113, 870, 1104, 972, 1326, 945, 1380, 1116, 1386, 1218},
 "Name" -> "Number of compositions of n into 3 ordered relatively prime parts.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000741/b000741.txt\">Table of n, a(n) for n = 1..10000</a>", "H. W. Gould, <a href=\"https://www.fq.math.ca/Scanned/2-4/gould.pdf\">Binomial coefficients, the bracket function and compositions with relatively prime summands</a>, Fib. Quart. 2(4) (1964), 241-260.", "C. Kimberling, <a href=\"http://www.cs.uwaterloo.ca/journals/JIS/VOL6/Kimberling/kimberling24.html\">Matrix Transformations of Integer Sequences</a>, J. Integer Seqs., Vol. 6, 2003.", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>"},
 "Formulae" -> {"Moebius transform of A000217(n-2).", "G.f.: 1 + Sum_{n>=1} a(n)*x^n/(1 - x^n) = (1 - 3*x + 3*x^2)/(1 - x)^3. - _Ilya Gutkovskiy_, Apr 26 2017"},
 "Examples" -> {"From _Gus Wiseman_, Oct 14 2020: (Start)", "The a(3) = 1 through a(8) = 18 triples:", "(1,1,1)  (1,1,2)  (1,1,3)  (1,1,4)  (1,1,5)  (1,1,6)", "(1,2,1)  (1,2,2)  (1,2,3)  (1,2,4)  (1,2,5)", "(2,1,1)  (1,3,1)  (1,3,2)  (1,3,3)  (1,3,4)", "(2,1,2)  (1,4,1)  (1,4,2)  (1,4,3)", "(2,2,1)  (2,1,3)  (1,5,1)  (1,5,2)", "(3,1,1)  (2,3,1)  (2,1,4)  (1,6,1)", "(3,1,2)  (2,2,3)  (2,1,5)", "(3,2,1)  (2,3,2)  (2,3,3)", "(4,1,1)  (2,4,1)  (2,5,1)", "(3,1,3)  (3,1,4)", "(3,2,2)  (3,2,3)", "(3,3,1)  (3,3,2)", "(4,1,2)  (3,4,1)", "(4,2,1)  (4,1,3)", "(5,1,1)  (4,3,1)", "(5,1,2)", "(5,2,1)", "(6,1,1)", "(End)"},
 "CrossReferences" -> {"A000010 is the length-2 version.", "A000217(n-2) does not require relative primality.", "A000740 counts these compositions of any length.", "A000742 is the length-4 version.", "A000837 counts relatively prime partitions.", "A023023 is the unordered version.", "A101271 is the strict case.", "A101391 has this as column k = 3.", "A284825*6 is the pairwise non-coprime case.", "A291166 intersected with A014311 ranks these compositions.", "A337461 is the pairwise coprime instead of relatively prime version.", "A337603 counts length-3 compositions whose distinct parts are pairwise coprime.", "A337604 is the pairwise non-coprime instead of relatively prime version.", "Cf. A001399, A007997, A023022, A078374, A337450, A337451, A337602."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {1, 4},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Edited by _Alois P. Heinz_, Feb 08 2011"},
 "MathematicaCode" -> {"mobtr[p_] := Module[{f}, f[n_] := f[n] = Sum[MoebiusMu[n/d]*p[d], {d, Divisors[n]}]; f]; A000217[n_] := n*(n+1)/2; a = mobtr[A000217[#-2]&]; Table[a[n], {n, 1, 58}] (* _Jean-François Alcover_, Mar 12 2014, after _Alois P. Heinz_ *)", "Table[Length[Select[Join@@Permutations/@IntegerPartitions[n,{3}],GCD@@#==1&]],{n,0,30}] (* _Gus Wiseman_, Oct 14 2020 *)"},
 "MapleCode" -> {"with(numtheory):", "mobtr:= proc(p)", "proc(n) option remember;", "add(mobius(n/d)*p(d), d=divisors(n))", "end", "end:", "A000217:= n-> n*(n+1)/2:", "a:= mobtr(n-> A000217(n-2)):", "seq(a(n), n=1..58);  # _Alois P. Heinz_, Feb 08 2011"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000010", "A000217", "A000740", "A000742", "A000837", "A001399", "A007997", "A014311", "A023022", "A023023", "A078374", "A101271", "A101391", "A284825", "A291166", "A337450", "A337451", "A337461", "A337602", "A337603", "A337604"},
 "PureFunction" -> Function[n, Sum[MoebiusMu[n/d]*(d - 2)*((d - 1)/2), {d, Divisors[n]}]],
 "LLMComment" -> "Counts compositions of n into 3 ordered relatively prime parts using the Mobius transform of triangular numbers T(n-2) = (n-2)(n-1)/2.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 58
|>]
|>