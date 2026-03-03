<|"ID" -> "A000998", "Sequence" -> {1, 3, 6, 11, 24, 69, 227, 753, 2451, 
   8004, 27138, 97806, 375313, 1511868, 6292884, 26826701, 116994453, 
   523646202, 2414394601, 11487130362, 56341183365, 284110648983, 
   1468690344087, 7766823788295, 41976012524088, 231812530642644, 
   1308325741771908}, "Name" -> "From a differential equation.", 
 "Comments" -> {"When preceded by {0, 0, 1, 0, 0}, this sequence shifts 3 \
places under binomial transform. - _Olivier G\[EAcute]rard_, Aug 12 2016"}, 
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic \
Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, \
The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this \
sequence)."}, "Links" -> {"Alois P. Heinz, <a \
href=\"/A000998/b000998.txt\">Table of n, a(n) for n = 0..695</a>", "S. \
Tauber, <a href=\"https://www.jstor.org/stable/2308653\">On generalizations \
of the exponential function</a>, Amer. Math. Monthly, 67 (1960), 763-767."}, 
 "Formulae" -> {"G.f.: A(x) = Sum(x^(3*k-3)/Product(1-l*x,l = 0 .. k)^3,k = 0 \
.. infinity). - _Vladeta Jovovic_, Feb 05 2008"}, "Examples" -> {}, 
 "CrossReferences" -> {}, "Keywords" -> {"nonn", "eigen"}, 
 "Offset" -> {0, 2}, "Author" -> "_N. J. A. Sloane_", 
 "Extensions" -> {"More terms from _Vladeta Jovovic_, Feb 05 2008"}, 
 "MathematicaCode" -> {"b[n_] := b[n] = If[n<3, {0, 0, 1}[[n+1]], \
Sum[Binomial[n-3, j] b[j], {j, 0, n-3}]];", "a[n_] := b[n+5];", "a /@ \
Range[0, 30] (* _Jean-Fran\[CCedilla]ois Alcover_, Oct 27 2020, after _Alois \
P. Heinz_ *)"}, "MapleCode" -> 
  {"b:= proc(n) option remember; `if`(n<3, [0$2, 1][n+1],", 
   "add(binomial(n-3, j)*b(j), j=0..n-3))", "end:", "a:= n-> b(n+5):", 
   "seq(a(n), n=0..30);  # _Alois P. Heinz_, May 21 2019"}, 
 "OtherCode" -> <||>, "FormerIDs" -> {"M2549", "N1009", "#26", "Nov", "05", 
   "2025", "15:35:23"}, "CrossReferenceIDs" -> {}|>
