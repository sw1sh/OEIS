<|
 "ID" -> "A000754",
 "FormerIDs" -> {},
 "Revision" -> 48,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 4, 12, 33, 96, 317, 1218, 5425, 27608, 158129, 1006574, 7048657, 53847420, 445643681, 3971876930, 37928628529, 386337833232, 4181155148673, 47912508680086, 579538956964241, 7378919177090244, 98648882783190305},
 "Name" -> "Boustrophedon transform of odd numbers.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000754/b000754.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>.", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996), 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"From _Reinhard Zumkeller_, Nov 02 2013: (Start)", "a(n) = Sum_{k=0..n} A116666(n+1,k)*A000111(n-k).", "a(n) = Sum_{k=0..n} A109449(n,k)*(2*k + 1). (End)", "E.g.f.: (sec(x) + tan(x))*exp(x)*(2*x + 1). - _Sergei N. Gladkovskii_, Oct 30 2014", "a(n) ~ n! * (Pi+1) * exp(Pi/2) * 2^(n+2) / Pi^(n+1). - _Vaclav Kotesovec_, Oct 30 2014"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A005408."},
 "Keywords" -> {"nonn", "nice", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"CoefficientList[Series[(Sec[x]+Tan[x])*E^x*(2*x+1), {x, 0, 20}], x] * Range[0, 20]! (* _Vaclav Kotesovec_, Oct 30 2014 after _Sergei N. Gladkovskii_ *)", "t[n_, 0] := 2n + 1; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000754 n = sum $ zipWith (*) (a109449_row n) [1, 3 ..]\n-- _Reinhard Zumkeller_, Nov 02 2013"},
 "Python" -> {"from itertools import accumulate, count, islice\ndef A000754_gen(): # generator of terms\nblist = tuple()\nfor i in count(1,2):\nyield (blist := tuple(accumulate(reversed(blist),initial=i)))[-1]\nA000754_list = list(islice(A000754_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A005408"},
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := 2*m + 1; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of odd numbers (2n+1), computed via the standard boustrophedon triangle recurrence starting with t[n,0]=2n+1.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>