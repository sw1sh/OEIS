<|
 "ID" -> "A000716",
 "FormerIDs" -> {"M2788", "N1123"},
 "Revision" -> 128,
 "LastModified" -> "Nov 05 2025 15:21:39",
 "Sequence" -> {1, 3, 9, 22, 51, 108, 221, 429, 810, 1479, 2640, 4599, 7868, 13209, 21843, 35581, 57222, 90882, 142769, 221910, 341649, 521196, 788460, 1183221, 1762462, 2606604, 3829437, 5590110, 8111346, 11701998, 16790136, 23964594, 34034391, 48104069, 67679109, 94800537, 132230021, 183686994, 254170332},
 "Name" -> "Number of partitions of n into parts of 3 kinds.",
 "Comments" -> {},
 "References" -> {"H. Gupta et al., Tables of Partitions. Royal Society Mathematical Tables, Vol. 4, Cambridge Univ. Press, 1958, p. 122.", "Carlos J. Moreno, Partitions, congruences and Kac-Moody Lie algebras. Preprint, 37pp., no date. See Table I.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Seiichi Manyama, <a href=\"/A000716/b000716.txt\">Table of n, a(n) for n = 0..10000</a> (first 501 terms from T. D. Noe)", "Roland Bacher and P. De La Harpe, <a href=\"https://hal.archives-ouvertes.fr/hal-01285685/document\">Conjugacy growth series of some infinitely generated groups</a>, 2016, hal-01285685v2.", "Victor J. W. Guo and Jiang Zeng, <a href=\"https://arxiv.org/abs/1205.4340\">Two truncated identities of Gauss</a>, arXiv 1205.4340 [math.CO], 2012. - _N. J. A. Sloane_, Oct 10 2012", "Masazumi Honda and Takuya Yoda, <a href=\"https://arxiv.org/abs/2203.17091\">String theory, N = 4 SYM and Riemann hypothesis</a>, arXiv:2203.17091 [hep-th], 2022.", "INRIA Algorithms Project, <a href=\"http://ecs.inria.fr/services/structure?nbr=391\">Encyclopedia of Combinatorial Structures 391</a>", "Vladimir P. Kostov, <a href=\"https://arxiv.org/abs/1504.00883\">Asymptotic expansions of zeros of a partial theta function</a>, arXiv:1504.00883 [math.CA], 2015.", "Vladimir P. Kostov, <a href=\"https://arxiv.org/abs/1510.02584\">Stabilization of the asymptotic expansions of the zeros of a partial theta function</a>, arXiv preprint arXiv:1510.02584 [math.CA], 2015.", "Vaclav Kotesovec, <a href=\"https://arxiv.org/abs/1509.08708\">A method of finding the asymptotics of q-series based on the convolution of generating functions</a>, arXiv:1509.08708 [math.CO], Sep 30 2015, p. 8.", "Pierre Nataf, Miklós Lajkó, Alexander Wietek, Karlo Penc, Frédéric Mila, and Andreas M. Läuchli, <a href=\"https://arxiv.org/abs/1601.00958\">Chiral spin liquids in triangular lattice SU(N) fermionic Mott insulators with artificial gauge fields</a>, arXiv preprint arXiv:1601.00958 [cond-mat.quant-gas], 2016.", "Simon Plouffe, <a href=\"https://arxiv.org/abs/2509.15609\">Numbers in the base e^Pi</a>, arXiv:2509.15609 [math.NT], 2025. See p. 11/24, marked 8.", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "<a href=\"/index/Pro#1mxtok\">Index entries for expansions of Product_{k >= 1} (1-x^k)^m</a>"},
 "Formulae" -> {"G.f.: Product_{m>=1} 1/(1-x^m)^3.", "EULER transform of 3, 3, 3, 3, 3, 3, 3, 3, ...", "a(0)=1, a(n) = 1/n*Sum_{k=0..n-1} 3*a(k)*sigma_1(n-k). - _Joerg Arndt_, Feb 05 2011", "a(n) ~ exp(Pi * sqrt(2*n)) / (8 * sqrt(2) * n^(3/2)) * (1 - (3/Pi + Pi/8) / sqrt(2*n)). - _Vaclav Kotesovec_, Feb 28 2015, extended Jan 16 2017", "G.f.: exp(3*Sum_{k>=1} x^k/(k*(1 - x^k))). - _Ilya Gutkovskiy_, Feb 06 2018", "Empirical: Sum_{n>=0} a(n) / exp(n*Pi) = 2 * exp(-Pi/8) * 2^(1/8) * Gamma(3/4)^3 / Pi^(3/4) = A388086. - _Simon Plouffe_, Sep 14 2025"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000712.", "Column 3 of A144064."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Extended with formula from _Christian G. Bower_, Apr 15 1998"},
 "MathematicaCode" -> {"a[0] = 1; a[n_] := a[n] = 1/n*Sum[3*a[k]*DivisorSigma[1, n-k], {k, 0, n-1}]; Table[a[n], {n, 0, 40}] (* _Jean-François Alcover_, Mar 03 2014, after _Joerg Arndt_ *)", "(1/QPochhammer[q]^3 + O[q]^40)[[3]] (* _Vladimir Reshetnikov_, Nov 21 2016 *)"},
 "MapleCode" -> {"with(numtheory): a:= proc(n) option remember; `if`(n=0, 1, add(add(d*3, d=divisors(j)) *a(n-j), j=1..n)/n) end: seq(a(n), n=0..40); # _Alois P. Heinz_, May 20 2013"},
 "OtherCode" -> <|
 "PARI" -> {"Vec(1/eta('x+O('x^66))^3) \\\\ _Joerg Arndt_, Apr 28 2013"},
 "Python" -> {"from functools import lru_cache\nfrom sympy import divisor_sigma\n@lru_cache(maxsize=None)\ndef A000716(n): return sum(A000716(k)*divisor_sigma(n-k) for k in range(n))*3//n if n else 1 # _Chai Wah Wu_, Sep 25 2023"}
|>,
 "CrossReferenceIDs" -> {"A000712", "A144064"},
 "PureFunction" -> Function[n, SeriesCoefficient[Product[1/(1 - x^m)^3, {m, 1, n + 1}], {x, 0, n}]],
 "LLMComment" -> "Counts partitions of n into parts of 3 kinds (triple the usual partition count); computed via series coefficient of the generating function Product 1/(1-x^m)^3.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 39
|>]
|>