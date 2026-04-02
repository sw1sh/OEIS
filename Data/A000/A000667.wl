<|
 "ID" -> "A000667",
 "FormerIDs" -> {},
 "Revision" -> 110,
 "LastModified" -> "Nov 26 2025 15:59:31",
 "Sequence" -> {1, 2, 4, 9, 24, 77, 294, 1309, 6664, 38177, 243034, 1701909, 13001604, 107601977, 959021574, 9157981309, 93282431344, 1009552482977, 11568619292914, 139931423833509, 1781662223749884, 23819069385695177, 333601191667149054, 4884673638115922509},
 "Name" -> "Boustrophedon transform of all-1's sequence.",
 "Comments" -> {"Fill in a triangle, like Pascal's triangle, beginning each row with a 1 and filling in rows alternately right to left and left to right.", "Row sums of triangle A109449. - _Reinhard Zumkeller_, Nov 04 2013"},
 "References" -> {},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000667/b000667.txt\">Table of n, a(n) for n = 0..485</a> (first 101 terms from T. D. Noe)", "C. K. Cook, M. R. Bacon, and R. A. Hillman, <a href=\"https://www.fq.math.ca/Papers1/55-3/CookBaconHillman01222017.pdf\">Higher-order Boustrophedon transforms for certain well-known sequences</a>, Fib. Q., 55(3) (2017), 201-208.", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>.", "J. Millar, N. J. A. Sloane, and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory Ser. A, 76(1) (1996), 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "J. Millar, N. J. A. Sloane, and N. E. Young, <a href=\"https://doi.org/10.1006/jcta.1996.0087\">A new operation on sequences: the Boustrophedon transform</a>, J. Combin. Theory Ser. A, 76(1) (1996), 44-54.", "Ludwig Seidel, <a href=\"https://babel.hathitrust.org/cgi/pt?id=hvd.32044092897461&amp;view=1up&amp;seq=176\">Über eine einfache Entstehungsweise der Bernoulli'schen Zahlen und einiger verwandten Reihen</a>, Sitzungsberichte der mathematisch-physikalischen Classe der königlich bayerischen Akademie der Wissenschaften zu München, volume 7 (1877), 157-187. [USA access only through the <a href=\"https://www.hathitrust.org/accessibility\">HATHI TRUST Digital Library</a>]", "Ludwig Seidel, <a href=\"https://www.zobodat.at/pdf/Sitz-Ber-Akad-Muenchen-math-Kl_1877_0157-0187.pdf\">Über eine einfache Entstehungsweise der Bernoulli'schen Zahlen und einiger verwandten Reihen</a>, Sitzungsberichte der mathematisch-physikalischen Classe der königlich bayerischen Akademie der Wissenschaften zu München, volume 7 (1877), 157-187. [Access through <a href=\"https://de.wikipedia.org/wiki/ZOBODAT\">ZOBODAT</a>]", "N. J. A. Sloane, <a href=\"http://neilsloane.com/doc/sg.txt\">My favorite integer sequences</a>, in Sequences and their Applications (Proceedings of SETA '98).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>."},
 "Formulae" -> {"E.g.f.: exp(x) * (tan(x) + sec(x)).", "Limit_{n->infinity} 2*n*a(n-1)/a(n) = Pi; lim_{n->infinity} a(n)*a(n-2)/a(n-1)^2 = 1 + 1/(n-1). - _Gerald McGarvey_, Aug 13 2004", "a(n) = Sum_{k=0..n} binomial(n, k)*A000111(n-k). a(2*n) = A000795(n) + A009747(n), a(2*n+1) = A002084(n) + A003719(n). - _Philippe Deléham_, Aug 28 2005", "a(n) = A227862(n, n * (n mod 2)). - _Reinhard Zumkeller_, Nov 01 2013", "G.f.: E(0)*x/(1-x)/(1-2*x) + 1/(1-x), where E(k) = 1 - x^2*(k + 1)*(k + 2)/(x^2*(k + 1)*(k + 2) - 2*(x*(k + 2) - 1)*(x*(k + 3) - 1)/E(k+1) ); (continued fraction). - _Sergei N. Gladkovskii_, Jan 16 2014", "a(n) ~ n! * exp(Pi/2) * 2^(n+2) / Pi^(n+1). - _Vaclav Kotesovec_, Jun 12 2015"},
 "Examples" -> {"...............1..............", "............1..->..2..........", ".........4..<-.3...<-..1......", "......1..->.5..->..8...->..9.."},
 "CrossReferences" -> {"Absolute value of pairwise sums of A009337.", "Column k=1 of A292975.", "Cf. A000111, A000795, A009747, A002084, A003719, A109449, A227862."},
 "Keywords" -> {"nonn", "easy", "nice"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_ and _Simon Plouffe_",
 "Extensions" -> {},
 "MathematicaCode" -> {"With[{nn=30},CoefficientList[Series[Exp[x](Tan[x]+Sec[x]),{x,0,nn}], x]Range[0,nn]!] (* _Harvey P. Dale_, Nov 28 2011 *)", "t[_, 0] = 1; t[n_, k_] := t[n, k] = t[n, k-1] + t[n-1, n-k];", "a[n_] := t[n, n];", "Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "SageMath" -> {"# Algorithm of L. Seidel (1877)\ndef A000667_list(n) :\nR = []; A = {-1:0, 0:0}\nk = 0; e = 1\nfor i in range(n) :\nAm = 1\nA[k + e] = 0\ne = -e\nfor j in (0..i) :\nAm += A[k]\nA[k] = Am\nk += e\n# print [A[z] for z in (-i//2..i//2)]\nR.append(A[e*i//2])\nreturn R\nA000667_list(10)  # _Peter Luschny_, Jun 02 2012"},
 "Haskell" -> {"a000667 n = if x == 1 then last xs else x\nwhere xs@(x:_) = a227862_row n\n-- _Reinhard Zumkeller_, Nov 01 2013"},
 "PARI" -> {"x='x+O('x^33); Vec(serlaplace( exp(x)*(tan(x) + 1/cos(x)) ) ) \\\\ _Joerg Arndt_, Jul 30 2016"},
 "Python" -> {"from itertools import islice, accumulate\ndef A000667_gen(): # generator of terms\nblist = tuple()\nwhile True:\nyield (blist := tuple(accumulate(reversed(blist),initial=1)))[-1]\nA000667_list = list(islice(A000667_gen(),20)) # _Chai Wah Wu_, Jun 11 2022"}
|>,
 "CrossReferenceIDs" -> {"A000111", "A000795", "A002084", "A003719", "A009337", "A009747", "A109449", "A227862", "A292975"},
 "PureFunction" -> Function[n, Module[{t}, t[_, 0] = 1; t[nn_, k_] := t[nn, k] = t[nn, k - 1] + t[nn - 1, nn - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of the all-1's sequence, computed via the standard boustrophedon triangle recurrence t[n,k] = t[n,k-1] + t[n-1,n-k] with t[n,0]=1, returning t[n,n].",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 24
|>]
|>