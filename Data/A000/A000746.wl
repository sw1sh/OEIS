<|
 "ID" -> "A000746",
 "FormerIDs" -> {},
 "Revision" -> 50,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 4, 13, 39, 120, 407, 1578, 7042, 35840, 205253, 1306454, 9148392, 69887664, 578392583, 5155022894, 49226836114, 501420422112, 5426640606697, 62184720675718, 752172431553308, 9576956842743904, 128034481788227195},
 "Name" -> "Boustrophedon transform of triangular numbers.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000746/b000746.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>.", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996), 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"a(n) = Sum_{k=0..n} A109449(n,k)*(k + 1)*(k + 2)/2. - _Reinhard Zumkeller_, Nov 03 2013", "E.g.f.: (sec(x) + tan(x))*exp(x)*(x^2 + 4*x + 2)/2. - _Sergei N. Gladkovskii_, Oct 30 2014", "a(n) ~ n! * (Pi^2 + 8*Pi + 8) * exp(Pi/2) * 2^(n-1) / Pi^(n+1). - _Vaclav Kotesovec_, Jun 12 2015"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000217, A000718, A109449."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"t[n_, 0] := (n + 1) (n + 2)/2; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000746 n = sum $ zipWith (*) (a109449_row n) $ tail a000217_list\n-- _Reinhard Zumkeller_, Nov 03 2013"},
 "Python" -> {"from itertools import accumulate, count, islice\ndef A000746_gen(): # generator of terms\nblist, c = tuple(), 1\nfor i in count(2):\nyield (blist := tuple(accumulate(reversed(blist),initial=c)))[-1]\nc += i\nA000746_list = list(islice(A000746_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"},
 "Magma" -> {"R<x>:=PowerSeriesRing(Rationals(), 30);\nCoefficients(R!(Laplace( (Sec(x)+Tan(x))*Exp(x)*(x^2+4*x+2)/2 ))); // _G. C. Greubel_, Jul 10 2025"},
 "SageMath" -> {"@CachedFunction\ndef f(n, k):\nif (k==0): return binomial(n+2,2)\nelse: return f(n, k-1) + f(n-1, n-k)\ndef A000746(n): return f(n,n)\n[A000746(n) for n in range(31)] # _G. C. Greubel_, Jul 10 2025"}
|>,
 "CrossReferenceIDs" -> {"A000217", "A000718", "A109449"},
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := (m + 1)*((m + 2)/2); t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of triangular numbers T(n)=(n+1)(n+2)/2, computed via the boustrophedon triangle recurrence where each row starts with a triangular number and each subsequent entry adds the previous entry in the same row plus an entry from the previous row.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>