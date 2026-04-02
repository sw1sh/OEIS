<|
 "ID" -> "A000738",
 "FormerIDs" -> {},
 "Revision" -> 55,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {0, 1, 3, 8, 25, 85, 334, 1497, 7635, 43738, 278415, 1949531, 14893000, 123254221, 1098523231, 10490117340, 106851450165, 1156403632189, 13251409502982, 160286076269309, 2040825708462175, 27283829950774822, 382127363497453243, 5595206208670390323},
 "Name" -> "Boustrophedon transform (first version) of Fibonacci numbers 0,1,1,2,3,...",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000738/b000738.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>.", "J. Millar, N. J. A. Sloane, and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory Ser. A, 76(1) (1996), 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "J. Millar, N. J. A. Sloane, and N. E. Young, <a href=\"https://doi.org/10.1006/jcta.1996.0087\">A new operation on sequences: the Boustrophedon transform</a>, J. Combin. Theory Ser. A, 76(1) (1996), 44-54.", "Ludwig Seidel, <a href=\"https://babel.hathitrust.org/cgi/pt?id=hvd.32044092897461&amp;view=1up&amp;seq=175\">Über eine einfache Entstehungsweise der Bernoulli'schen Zahlen und einiger verwandten Reihen</a>, Sitzungsberichte der mathematisch-physikalischen Classe der königlich bayerischen Akademie der Wissenschaften zu München, volume 7 (1877), 157-187. [USA access only through the <a href=\"https://www.hathitrust.org/accessibility\">HATHI TRUST Digital Library</a>]", "Ludwig Seidel, <a href=\"https://www.zobodat.at/pdf/Sitz-Ber-Akad-Muenchen-math-Kl_1877_0157-0187.pdf\">Über eine einfache Entstehungsweise der Bernoulli'schen Zahlen und einiger verwandten Reihen</a>, Sitzungsberichte der mathematisch-physikalischen Classe der königlich bayerischen Akademie der Wissenschaften zu München, volume 7 (1877), 157-187. [Access through <a href=\"https://de.wikipedia.org/wiki/ZOBODAT\">ZOBODAT</a>]", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"E.g.f.: (2/sqrt(5)) * exp(x/2) * sinh((sqrt(5)/2)*x) * (sin(x)+1) / cos(x). - _Alois P. Heinz_, Feb 08 2011", "a(n) ~ 4*(exp(sqrt(5)*Pi/2)-1) * (2*n/Pi)^(n+1/2) * exp(Pi/4-n-sqrt(5)*Pi/4) / sqrt(5). - _Vaclav Kotesovec_, Oct 05 2013", "a(n) = sum(A109449(n,k)*A000045(k): k=0..n). - _Reinhard Zumkeller_, Nov 03 2013"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000045, A000687, A000744, A092073, A109449."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Entry revised by _N. J. A. Sloane_, Mar 16 2011"},
 "MathematicaCode" -> {"FullSimplify[CoefficientList[Series[(2/Sqrt[5]) * E^(x/2) * (E^(Sqrt[5]/2*x)/2 - E^(-Sqrt[5]/2*x)/2) * (Sin[x]+1) / Cos[x], {x, 0, 20}], x]* Range[0, 20]!] (* _Vaclav Kotesovec_ after _Alois P. Heinz_, Oct 05 2013 *)", "t[n_, 0] := Fibonacci[n]; t[n_, k_] := t[n, k] = t[n, k-1] + t[n-1, n-k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {"read(transforms);", "with(combinat):", "F:=fibonacci;", "[seq(F(n),n=0..50)];", "BOUS2(%);"},
 "OtherCode" -> <|
 "Haskell" -> {"a000738 n = sum $ zipWith (*) (a109449_row n) a000045_list\n-- _Reinhard Zumkeller_, Nov 03 2013"},
 "Python" -> {"from itertools import islice, accumulate\ndef A000738_gen(): # generator of terms\nblist, a, b = tuple(), 0, 1\nwhile True:\nyield (blist := tuple(accumulate(reversed(blist),initial=a)))[-1]\na, b = b, a+b\nA000738_list = list(islice(A000738_gen(),30)) # _Chai Wah Wu_, Jun 11 2022"}
|>,
 "CrossReferenceIDs" -> {"A000045", "A000687", "A000744", "A092073", "A109449"},
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := Fibonacci[m]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of Fibonacci numbers, computed via a triangular recurrence where t[n,0]=Fibonacci[n] and t[n,k]=t[n,k-1]+t[n-1,n-k], returning t[n,n].",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 24
|>]
|>