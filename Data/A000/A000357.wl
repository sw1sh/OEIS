<|
 "ID" -> "A000357",
 "Sequence" -> {1, 1, 5, 35, 315, 3455, 44590, 660665, 11035095, 204904830, 4183174520, 93055783320, 2238954627848, 57903797748386, 1601122732128779, 47120734323344439, 1470076408565099152, 48449426629560437576, 1681560512531504058350, 61293054886119796799892},
 "Name" -> "Number of 5-level labeled rooted trees with n leaves.",
 "Comments" -> {},
 "References" -> {"J. de la Cal, J. Carcamo, Set partitions and moments of random variables, J. Math. Anal. Applic. 378 (2011) 16 doi:10.1016/j.jmaa.2011.01.002 Remark 5", "J. Ginsburg, Iterated exponentials, Scripta Math., 11 (1945), 340-353.", "T. Hogg and B. A. Huberman, Attractors on finite sets: the dissipative dynamics of computing structures, Phys. Review A 32 (1985), 2338-2346.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000357/b000357.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Bala, <a href=\"/A035342/a035342_Bala.txt\">Generalized Dobinski formulas</a>.", "P. J. Cameron, <a href=\"https://cs.uwaterloo.ca/journals/JIS/VOL3/groups.html\">Sequences realized by oligomorphic permutation groups</a>, J. Integ. Seqs. Vol. 3 (2000), #00.1.5.", "Jekuthiel Ginsburg, <a href=\"/A000405/a000405.pdf\">Iterated exponentials</a>, Scripta Math., 11 (1945), 340-353. [Annotated scanned copy]", "Gottfried Helms, <a href=\"http://go.helms-net.de/math/binomial/04_5_SummingBellStirling.pdf\">Bell Numbers</a>, 2008.", "T. Hogg and B. A. Huberman, <a href=\"/A000258/a000258.pdf\">Attractors on finite sets: the dissipative dynamics of computing structures</a>,  Phys. Review A 32 (1985), 2338-2346. (Annotated scanned copy)", "INRIA Algorithms Project, <a href=\"http://ecs.inria.fr/services/structure?nbr=294\">Encyclopedia of Combinatorial Structures 294</a>", "<a href=\"/index/Ro#rooted\">Index entries for sequences related to rooted trees</a>"},
 "Formulae" -> {"E.g.f.: exp(exp(exp(exp(exp(x)-1)-1)-1)-1).", "Dobinski-type formula: for n >= 1, a(n) = 1/e * Sum_{k >= 0} R(n, k)/k!, where R(n, x) denotes the n-th row polynomial of A039811. - _Peter Bala_, Nov 00 2025"},
 "Examples" -> {},
 "CrossReferences" -> {"a(n)=|A039813(n,1)| (first column of triangle).", "Cf. A000110, A000258, A000307, A000405, A001669, A039811.", "Column k=4 of A144150."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Extended with new description by _Christian G. Bower_, Aug 15 1998"},
 "MathematicaCode" -> {"max = 17; Join[{1}, MatrixPower[Array[StirlingS2, {max, max}], 5][[All, 1]]] (* _Jean-François Alcover_, Mar 03 2014 *)"},
 "MapleCode" -> {"g:= proc(p) local b; b:=proc(n) option remember; if n=0 then 1 else (n-1)! *add(p(k)*b(n-k)/ (k-1)!/ (n-k)!, k=1..n) fi end end: a:= g(g(g(g(1)))): seq(a(n), n=0..30);  # _Alois P. Heinz_, Sep 11 2008"},
 "OtherCode" -> <|
 
|>,
 "FormerIDs" -> {"M3979", "N1648", "#57", "Nov", "09", "2025", "10:32:42"},
 "CrossReferenceIDs" -> {"A000110", "A000258", "A000307", "A000405", "A001669", "A039811", "A039813", "A144150"},
 "PureFunction" -> Function[n, If[n == 0, 1, MatrixPower[Array[StirlingS2, {n + 1, n + 1}], 5][[n + 1,1]]]],
 "LLMComment" -> "Counts 5-level labeled rooted trees with n leaves; computed via the 5th matrix power of the Stirling numbers of the second kind matrix, extracting the first column.",
 "SequenceClassification" -> "Combinatorial"
|>