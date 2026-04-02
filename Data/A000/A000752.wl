<|
 "ID" -> "A000752",
 "FormerIDs" -> {},
 "Revision" -> 42,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 3, 9, 28, 93, 338, 1369, 6238, 31993, 183618, 1169229, 8187598, 62545893, 517622498, 4613366689, 44054301358, 448733127793, 4856429646978, 55650582121749, 673136951045518, 8570645832753693, 114581094529057058, 1604780986816602409, 23497612049668468078},
 "Name" -> "Boustrophedon transform of powers of 2.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000752/b000752.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>.", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996) 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"E.g.f.: exp(2*x) (tan(x) + sec(x)).", "a(n) = Sum_{k=0..n} A109449(n,k)*2^k. - _Reinhard Zumkeller_, Nov 03 2013", "G.f.: E(0)*x/(1 - 2*x)/(1 - 3*x) + 1/(1 - 2*x), where E(k) = 1 - x^2*(k+1)*(k+2)/(x^2*(k+1)*(k+2) - 2*(x*(k+3) - 1)*(x*(k+4)  -1)/E(k+1) ); (continued fraction). - _Sergei N. Gladkovskii_, Jan 16 2014", "a(n) ~ n! * exp(Pi) * 2^(n+2) / Pi^(n+1). - _Vaclav Kotesovec_, Jun 12 2015"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000079, A000734.", "Column k=2 of A292975."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"t[n_, 0] := 2^n; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)", "With[{nn=30},CoefficientList[Series[Exp[2x](Tan[ x]+Sec[x]),{x,0,nn}],x] Range[ 0,nn]!] (* _Harvey P. Dale_, Dec 15 2018 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000752 n = sum $ zipWith (*) (a109449_row n) a000079_list\n-- _Reinhard Zumkeller_, Nov 03 2013"},
 "Python" -> {"from itertools import accumulate, islice\ndef A000752_gen(): # generator of terms\nblist, m = tuple(), 1\nwhile True:\nyield (blist := tuple(accumulate(reversed(blist),initial=m)))[-1]\nm *= 2\nA000752_list = list(islice(A000752_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A000079", "A000734", "A292975"},
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := 2^m; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of powers of 2, computed via the triangle recurrence t[n,0]=2^n, t[n,k]=t[n,k-1]+t[n-1,n-k], returning t[n,n].",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 24
|>]
|>