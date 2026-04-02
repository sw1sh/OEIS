<|
 "ID" -> "A000660",
 "FormerIDs" -> {},
 "Revision" -> 55,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 2, 5, 14, 41, 136, 523, 2330, 11857, 67912, 432291, 3027166, 23125673, 191389108, 1705788659, 16289080922, 165919213089, 1795666675824, 20576824369027, 248892651678198, 3168999664907705, 42366404751871660, 593368400878431795, 8688251294851280594},
 "Name" -> "Boustrophedon transform of 1,1,2,3,4,5,...",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000660/b000660.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A 44-54 1996 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"a(n) = Sum_{k=0..n} A109449(n,k)*A028310(k). - _Reinhard Zumkeller_, Nov 04 2013", "E.g.f.: (x*exp(x) + 1)*(sec(x) + tan(x)). - _Sergei N. Gladkovskii_, Oct 28 2014", "a(n) = A231179(n) + A000111(n). - _Sergei N. Gladkovskii_, Oct 28 2014", "a(n) ~ n! * (2 + Pi*exp(Pi/2)) * (2/Pi)^(n+1). - _Vaclav Kotesovec_, Jun 12 2015"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000111, A028310, A109449, A231179."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_, _Simon Plouffe_",
 "Extensions" -> {},
 "MathematicaCode" -> {"a[n_] := n! SeriesCoefficient[(1+x Exp[x])(1+Sin[x])/Cos[x], {x, 0, n}];", "Table[a[n], {n, 0, 21}] (* _Jean-François Alcover_, Jul 30 2018, after _Sergei N. Gladkovskii_ *)"},
 "MapleCode" -> {"seq(coeff(series(factorial(n)*(x*exp(x)+1)*(sec(x)+tan(x)), x,n+1),x,n),n=0..25); # _Muniru A Asiru_, Jul 30 2018"},
 "OtherCode" -> <|
 "SageMath" -> {"# Algorithm of L. Seidel (1877)\ndef A000660_list(n) :\nR = []; A = {-1:0, 0:1}\nk = 0; e = 1\nfor i in range(n) :\nAm = i\nA[k + e] = 0\ne = -e\nfor j in (0..i) :\nAm += A[k]\nA[k] = Am\nk += e\nprint([A[z] for z in (-i//2..i//2)])\nR.append(A[e*i//2])\nreturn R\nA000660_list(10) # _Peter Luschny_, Jun 02 2012"},
 "Haskell" -> {"a000660 n = sum $ zipWith (*) (a109449_row n) (1 : [1..])\n-- _Reinhard Zumkeller_, Nov 04 2013"},
 "Python" -> {"from itertools import accumulate, count, islice\ndef A000660_gen(): # generator of terms\nyield 1\nblist = (1,)\nfor i in count(1):\nyield (blist := tuple(accumulate(reversed(blist),initial=i)))[-1]\nA000660_list = list(islice(A000660_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A000111", "A028310", "A109449", "A231179"},
 "PureFunction" -> Function[n, n!*SeriesCoefficient[(1 + x*Exp[x])*((1 + Sin[x])/Cos[x]), {x, 0, n}]],
 "LLMComment" -> "Boustrophedon transform of 1,1,2,3,4,5,...; computed via the e.g.f. (1+x*exp(x))*(sec(x)+tan(x)) by extracting the n-th series coefficient and multiplying by n!.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 24
|>]
|>