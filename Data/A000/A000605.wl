<|
 "ID" -> "A000605",
 "FormerIDs" -> {"M4406", "N1860"},
 "Revision" -> 54,
 "LastModified" -> "Feb 22 2026 10:13:16",
 "Sequence" -> {1, 7, 33, 123, 257, 515, 925, 1419, 2109, 3071, 4169, 5575, 7153, 9171, 11513, 14147, 17077, 20479, 24405, 28671, 33401, 38911, 44473, 50883, 57777, 65267, 73525, 82519, 91965, 101943, 113081, 124487, 137065, 150555, 164517, 179579, 195269, 212095},
 "Name" -> "Number of points of norm <= n in cubic lattice.",
 "Comments" -> {},
 "References" -> {"J. H. Conway and N. J. A. Sloane, \"Sphere Packings, Lattices and Groups\", Springer-Verlag, p. 107.", "H. Gupta, A Table of Values of N_3(t), Proc. National Institute of Sciences of India, 13 (1947), 35-63.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Chai Wah Wu, <a href=\"/A000605/b000605.txt\">Table of n, a(n) for n = 0..10000</a> (terms 0..500 from T. D. Noe)", "W. Fraser and C. C. Gotlieb, <a href=\"https://doi.org/10.1090/S0025-5718-1962-0155788-9\">A calculation of the number of lattice points in the circle and sphere</a>, Math. Comp., 16 (1962), 282-290.", "Z. C. Holden, R. M. Richard, and J. M. Herbert, <a href=\"https://doi.org/10.1063/1.4850655\">Periodic boundary conditions for QM/MM calculations: Ewald summation for extended Gaussian basis sets</a>, The Journal of Chemical Physics, J. Chem. Phys. 139, 244108 (2013)."},
 "Formulae" -> {"a(n) = A117609(n^2). - _R. J. Mathar_, Apr 21 2010", "a(n) = [x^(n^2)] theta_3(x)^3/(1 - x), where theta_3() is the Jacobi theta function. - _Ilya Gutkovskiy_, Apr 14 2018"},
 "Examples" -> {},
 "CrossReferences" -> {"Column k=3 of A302997.", "Cf. A117609 (number of lattice points inside the ball x^2+y^2+z^2 <= n)."},
 "Keywords" -> {"nonn", "changed"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _David W. Wilson_, May 22 2000"},
 "MathematicaCode" -> {"Table[Sum[SquaresR[3, k], {k, 0, n^2}], {n, 0, 37}]"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "C" -> {"int A000605(int i)\n{\nconst int ring = i*i;\nint result = 0;\nfor (int a = -i; a <= i; a++)\nfor (int b = -i; b <= i; b++)\nfor (int c = -i; c <= i; c++)\nif ( ring >= a*a+b*b+c*c )  result++;\nreturn result;\n} /* _Oskar Wieland_, Apr 08 2013 */"},
 "PARI" -> {"N=66;  q='q+O('q^(N^2));\nt=Vec((eta(q^2)^5/(eta(q)^2*eta(q^4)^2))^3/(1-q));  /* A117609 */\nvector(sqrtint(#t),n,t[(n-1)^2+1])\n/* _Joerg Arndt_, Apr 08 2013 */"},
 "Python" -> {"from math import isqrt\ndef A000605(n): return 1+((n<<1)+sum(1+((s:=isqrt(t:=(n+k)*(n-k)))<<1)+(sum(isqrt(t-m**2) for m in range(s+1))<<2) for k in range(1,n+1))<<1) # _Chai Wah Wu_, Feb 21 2026"}
|>,
 "CrossReferenceIDs" -> {"A117609", "A302997"},
 "PureFunction" -> Function[n, Sum[SquaresR[3, k], {k, 0, n^2}]],
 "LLMComment" -> "Counts integer lattice points (x,y,z) with x^2+y^2+z^2 <= n^2 by summing the number of representations as a sum of 3 squares from 0 to n^2.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 38
|>]
|>