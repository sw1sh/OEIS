<|
 "ID" -> "A000107",
 "FormerIDs" -> {"M1442", "N0570"},
 "Revision" -> 70,
 "LastModified" -> "Nov 05 2025 15:21:38",
 "Sequence" -> {0, 1, 2, 5, 13, 35, 95, 262, 727, 2033, 5714, 16136, 45733, 130046, 370803, 1059838, 3035591, 8710736, 25036934, 72069134, 207727501, 599461094, 1731818878, 5008149658, 14496034714, 41993925955, 121747732406, 353221737526, 1025471857282, 2978995353959, 8658997820084},
 "Name" -> "Number of rooted trees with n nodes and a single labeled node; pointed rooted trees; vertebrates.",
 "Comments" -> {},
 "References" -> {"F. Bergeron, G. Labelle and P. Leroux, Combinatorial Species and Tree-Like Structures, Camb. 1998, p. 61, 62 (2.1.8-2.1.10).", "J. Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 134.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000107/b000107.txt\">Table of n, a(n) for n = 0..1000</a> (first 201 terms from T. D. Noe)", "Bernhard Gittenberger, Emma Yu Jin, Michael Wallner, <a href=\"https://arxiv.org/abs/1707.02144\">On the shape of random Pólya structures</a>, arXiv|1707.02144 [math.CO], 2017-2018; Discrete Math., 341 (2018), 896-911.", "R. K. Guy, <a href=\"/A005347/a005347.pdf\">The Second Strong Law of Small Numbers</a>, Math. Mag, 63 (1990), no. 1, 3-20. [Annotated scanned copy]", "R. Harary, R. W. Robinson, <a href=\"http://dx.doi.org/10.1007/BF02579217\">Isomorphic factorizations VIII: bisectable trees</a>, Combinatorica 4 (2) (1984) 169-179, eq. (4.12).", "INRIA Algorithms Project, <a href=\"http://ecs.inria.fr/services/structure?nbr=123\">Encyclopedia of Combinatorial Structures 123</a>", "R. J. Mathar, <a href=\"https://arxiv.org/abs/1603.00077\">Topologically distinct sets of non-intersecting circles in the plane</a>, arXiv:1603.00077 [math.CO] (2016), Table 6.", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "<a href=\"/index/Ro#rooted\">Index entries for sequences related to rooted trees</a>", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>"},
 "Formulae" -> {"G.f.: A000081(x)/(1-A000081(x)), where A000081(x) is the g.f. of A000081 [Harary-Robinson]. - _R. J. Mathar_, Sep 16 2015", "a(n) ~ A340310 * A051491^n / sqrt(n). - _Vaclav Kotesovec_, Jan 04 2021"},
 "Examples" -> {},
 "CrossReferences" -> {"Row sums of A339067.", "INVERT transform of A000081.", "Column k=1 of A008295."},
 "Keywords" -> {"nonn", "easy", "nice"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Better description from _Christian G. Bower_, Apr 15 1998"},
 "MathematicaCode" -> {"b[0] = 0; b[1] = 1; b[n_] := b[n] = Sum[ Sum[ d*b[d], {d, Divisors[j]}]*b[n-j], {j, 1, n-1}]/(n-1); a[n_] := a[n] = b[n] + Sum[ a[n-i]*b[i], {i, 1, n-1}]; Table[ a[n], {n, 0, 26}](* _Jean-François Alcover_, Mar 07 2012, after _Alois P. Heinz_ *)"},
 "MapleCode" -> {"with(numtheory): b:= proc(n) option remember; `if`(n<2, n, add(add(d*b(d), d=divisors(j)) *b(n-j), j=1..n-1) /(n-1)) end: a:= proc(n) option remember; b(n) +add(a(n-i) *b(i), i=1..n-1) end: seq(a(n), n=0..26); # _Alois P. Heinz_, Jun 02 2009"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000081", "A008295", "A339067"},
 "PureFunction" -> Function[n, Module[{b, a}, b[0] = 0; b[1] = 1; b[k_] := b[k] = Sum[Sum[d*b[d], {d, Divisors[j]}]*b[k - j], {j, 1, k - 1}]/(k - 1); a[0] = 0; a[k_] := a[k] = b[k] + Sum[a[k - i]*b[i], {i, 1, k - 1}]; a[n]]],
 "LLMComment" -> "Counts rooted trees with n nodes and one labeled node (vertebrates), computed via a recursive formula using the rooted tree generating function A000081 and its convolution.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 31
|>]
|>