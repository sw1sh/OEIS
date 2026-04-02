<|
 "ID" -> "A000713",
 "FormerIDs" -> {"M2731", "N1096"},
 "Revision" -> 60,
 "LastModified" -> "Sep 25 2023 14:26:38",
 "Sequence" -> {1, 3, 8, 18, 38, 74, 139, 249, 434, 734, 1215, 1967, 3132, 4902, 7567, 11523, 17345, 25815, 38045, 55535, 80377, 115379, 164389, 232539, 326774, 456286, 633373, 874213, 1200228, 1639418, 2228546, 3015360, 4062065, 5448995, 7280060, 9688718, 12846507, 16972577},
 "Name" -> "EULER transform of 3, 2, 2, 2, 2, 2, 2, 2, ...",
 "Comments" -> {"Equals row sums of triangle A146023. - _Gary W. Adamson_, Oct 26 2008", "Partial sums of A000712. - _Geoffrey Critzer_, Apr 19 2012, corrected by _Omar E. Pol_, Jun 19 2012", "Equals the number of partitions of n with 1's of three kinds and all parts >1 of two kinds. - _Gregory L. Simay_, Mar 25 2018"},
 "References" -> {"H. Gupta et al., Tables of Partitions. Royal Society Mathematical Tables, Vol. 4, Cambridge Univ. Press, 1958, p. 122.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000713/b000713.txt\">Table of n, a(n) for n = 0..1000</a>", "INRIA Algorithms Project, <a href=\"http://ecs.inria.fr/services/structure?nbr=390\">Encyclopedia of Combinatorial Structures 390</a>", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>"},
 "Formulae" -> {"G.f.: A(x)/(1-x) where A(x) is g.f. for A000712. - _Geoffrey Critzer_, Apr 19 2012.", "From _Vaclav Kotesovec_, Aug 16 2015: (Start)", "a(n) ~ sqrt(3*n)/Pi * A000712(n).", "a(n) ~ exp(2*Pi*sqrt(n/3)) / (4*Pi*3^(1/4)*n^(3/4)).", "(End)", "G.f.: exp(Sum_{k>=1} (2*sigma_1(k) + 1)*x^k/k). - _Ilya Gutkovskiy_, Aug 21 2018"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000041, A000716.", "Row sums of triangle A093010.", "Cf. A146023. - _Gary W. Adamson_, Oct 26 2008"},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Extended with formula from _Christian G. Bower_, Apr 15 1998", "Definition changed by _N. J. A. Sloane_, Aug 15 2006"},
 "MathematicaCode" -> {"nn=20; g=Product[1/(1-x^i), {i,1,nn}]; c=1/(1-x); CoefficientList[Series[g^2/(1-x), {x,0,nn}], x] (* _Geoffrey Critzer_, Apr 19 2012 *)"},
 "MapleCode" -> {"with(numtheory): etr:= proc(p) local b; b:=proc(n) option remember; local d,j; if n=0 then 1 else add(add(d*p(d), d=divisors(j)) *b(n-j), j=1..n)/n fi end end: a:= etr(n-> `if`(n<2,3,2)): seq(a(n), n=0..40); # _Alois P. Heinz_, Sep 08 2008"},
 "OtherCode" -> <|
 "PARI" -> {"x='x+O('x^66); Vec(1/((1-x)*eta(x)^2)) \\\\ _Joerg Arndt_, May 01 2013"},
 "Python" -> {"from functools import lru_cache\nfrom sympy import divisor_sigma\n@lru_cache(maxsize=None)\ndef A000713(n): return sum(A000713(k)*((divisor_sigma(n-k)<<1)+1) for k in range(n))//n if n else 1 # _Chai Wah Wu_, Sep 25 2023"}
|>,
 "CrossReferenceIDs" -> {"A000041", "A000716", "A093010", "A146023"},
 "PureFunction" -> Function[n, SeriesCoefficient[Product[1/(1 - x^i), {i, 1, n + 1}]^2/(1 - x), {x, 0, n}]],
 "LLMComment" -> "Counts partitions into parts with repetition allowing two colors, accumulated via division by (1-x); computed as coefficient of x^n in the g.f. (Product[1/(1-x^i)]^2)/(1-x), i.e., A000712 g.f. divided by (1-x).",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 38
|>]
|>