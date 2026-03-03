<|"ID" -> "A000996", "Sequence" -> {1, 0, 0, 1, 1, 1, 2, 6, 17, 44, 112, 304, 
   918, 3040, 10623, 38161, 140074, 528594, 2068751, 8436893, 35813251, 
   157448068, 713084042, 3315414747, 15805117878, 77273097114, 387692392570, 
   1996280632656, 10542604575130, 57034787751655, 315649657181821}, 
 "Name" -> "Shifts 3 places left under binomial transform.", 
 "Comments" -> {}, "References" -> {"N. J. A. Sloane, A Handbook of Integer \
Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane \
and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, \
1995 (includes this sequence)."}, 
 "Links" -> {"Alois P. Heinz, <a href=\"/A000996/b000996.txt\">Table of n, \
a(n) for n = 0..300</a>", "M. Bernstein and N. J. A. Sloane, <a \
href=\"https://arxiv.org/abs/math/0205301\">Some canonical sequences of \
integers</a>, Linear Alg. Applications, 226-228 (1995), 57-72; erratum 320 \
(2000), 210; arXiv:math/0205301 [math.CO], 2002.", "M. Bernstein and N. J. A. \
Sloane, <a href=\"/A003633/a003633_1.pdf\">Some canonical sequences of \
integers</a>, Linear Alg. Applications, 226-228 (1995), 57-72; erratum 320 \
(2000), 210. [Link to Lin. Alg. Applic. version together with omitted \
figures]", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "S. \
Tauber, <a href=\"https://www.jstor.org/stable/2308653\">On generalizations \
of the exponential function</a>, Amer. Math. Monthly, 67 (1960), 763-767."}, 
 "Formulae" -> {"G.f. A(x) satisfies: A(x) = 1 + x^3 * A(x/(1 - x)) / (1 - \
x). - _Ilya Gutkovskiy_, Aug 09 2020"}, "Examples" -> {}, 
 "CrossReferences" -> {"Column k=3 of A143983."}, 
 "Keywords" -> {"nonn", "eigen"}, "Offset" -> {0, 7}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> 
  {"More terms from _Alois P. Heinz_, Sep 05 2008"}, 
 "MathematicaCode" -> {"a[n_] := a[n] = If[n <= 2 , {1, 0, 0}[[n+1]], 1+Sum \
[Binomial[n-3, k]*a[k], {k, 3, n-3}]]; Table[a[n], {n, 0, 30}] (* \
_Jean-Fran\[CCedilla]ois Alcover_, Mar 24 2014, after _Alois P. Heinz_ *)"}, 
 "MapleCode" -> {"a:= proc(n) option remember; local k; if n<=2 then \
[1,0,0][n+1] else 1+ add(binomial(n-3,k) *a(k), k=3..n-3) fi end: seq(a(n), \
n=0..29); # _Alois P. Heinz_, Sep 05 2008"}, "OtherCode" -> <||>, 
 "FormerIDs" -> {"M1618", "N0632", "#39", "Nov", "05", "2025", "15:35:23"}, 
 "CrossReferenceIDs" -> {"A143983"}|>
