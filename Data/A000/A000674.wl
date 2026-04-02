<|
 "ID" -> "A000674",
 "FormerIDs" -> {},
 "Revision" -> 44,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 3, 7, 16, 43, 138, 527, 2346, 11943, 68418, 435547, 3050026, 23300443, 192835698, 1718682167, 16412205306, 167173350543, 1809239622978, 20732358910387, 250773962554186, 3192953259262243, 42686640718266258, 597853508941160207},
 "Name" -> "Boustrophedon transform of 1, 2, 2, 2, 2, ...",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000674/b000674.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>.", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996), 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"a(n) = Sum_{k=0..n} A109449(n,k)*A040000(k). - _Reinhard Zumkeller_, Nov 04 2013", "E.g.f.: (sec(x) + tan(x))*(2*exp(x) - 1). - _Sergei N. Gladkovskii_, Oct 28 2014", "Binomial convolution of A000111 and A040000. - _Michael Somos_, Oct 30 2014", "a(n) ~ n! * (2*exp(Pi/2)-1) * 2^(n+2) / Pi^(n+1). - _Vaclav Kotesovec_, Jun 12 2015"},
 "Examples" -> {"G.f. = 1 + 3*x + 7*x^2 + 16*x^3 + 43*x^4 + 138*x^5 + 527*x^6 + 2346*x^7 + ..."},
 "CrossReferences" -> {"Cf. A000111, A040000, A109449."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_, _Simon Plouffe_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Feb 20 2011"},
 "MathematicaCode" -> {"With[{nn=30},CoefficientList[Series[(Sec[x]+Tan[x])(2Exp[x]-1),{x,0,nn}],x] Range[0,nn]!] (* _Harvey P. Dale_, Oct 04 2015 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000674 n = sum $ zipWith (*) (a109449_row n) (1 : repeat 2)\n-- _Reinhard Zumkeller_, Nov 04 2013"},
 "Python" -> {"from itertools import accumulate, islice\ndef A000674_gen(): # generator of terms\nyield 1\nblist = (1,)\nwhile True:\nyield (blist := tuple(accumulate(reversed(blist),initial=2)))[-1]\nA000674_list = list(islice(A000674_gen(),30)) # _Chai Wah Wu_, Jun 11 2022"}
|>,
 "CrossReferenceIDs" -> {"A000111", "A040000", "A109449"},
 "PureFunction" -> Missing["NotAvailable"],
 "LLMComment" -> "PureFunction has unbound variable nn.",
 "SequenceClassification" -> "Combinatorial"
|>