<|
 "ID" -> "A000745",
 "FormerIDs" -> {},
 "Revision" -> 41,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 5, 18, 57, 180, 617, 2400, 10717, 54544, 312353, 1988104, 13921501, 106350816, 880162337, 7844596536, 74910367309, 763030711936, 8257927397569, 94628877364936, 1144609672707741, 14573622985067744, 194834987492011649, 2728787718495477144, 39955604972310966797},
 "Name" -> "Boustrophedon transform of squares.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000745/b000745.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996) 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"a(n) ~ n! * (6 + Pi + 4/Pi) * exp(Pi/2) * 2^n / Pi^n. - _Vaclav Kotesovec_, Jun 12 2015", "E.g.f.: exp(x)*(x^2 + 3*x + 1)*(1+sin(x))/cos(x). - _Vaclav Kotesovec_, Jun 12 2015"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000290, A000697."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"CoefficientList[Series[E^(x)*(x^2+3*x+1)*(1+Sin[x])/Cos[x], {x, 0, 20}], x] * Range[0, 20]! (* _Vaclav Kotesovec_, Jun 12 2015 *)", "t[n_, 0] := (n + 1)^2; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000745 n = sum $ zipWith (*) (a109449_row n) $ tail a000290_list\n-- _Reinhard Zumkeller_, Nov 03 2013"},
 "Python" -> {"from itertools import accumulate, count, islice\ndef A000745_gen(): # generator of terms\nblist, c = tuple(), 1\nfor i in count(1):\nyield (blist := tuple(accumulate(reversed(blist),initial=c)))[-1]\nc += 2*i+1\nA000745_list = list(islice(A000745_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A000290", "A000697"},
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := (m + 1)^2; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of the squares (n+1)^2, computed via the triangular recurrence t[n,0]=(n+1)^2, t[n,k]=t[n,k-1]+t[n-1,n-k], with a(n)=t[n,n].",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 24
|>]
|>