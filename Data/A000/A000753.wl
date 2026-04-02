<|
 "ID" -> "A000753",
 "FormerIDs" -> {},
 "Revision" -> 37,
 "LastModified" -> "Jun 11 2022 15:33:05",
 "Sequence" -> {1, 2, 5, 16, 59, 243, 1101, 5461, 29619, 175641, 1137741, 8031838, 61569345, 510230087, 4549650423, 43452408496, 442620720531, 4790322653809, 54893121512453, 663974736739232, 8453986695437957, 113021461431438475},
 "Name" -> "Boustrophedon transform of Catalan numbers.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000753/b000753.txt\">Table of n, a(n) for n = 0..400</a>", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996), 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"a(n) = Sum_{k=0..n} A109449(n,k)*A000108(k). - _Reinhard Zumkeller_, Nov 05 2013", "E.g.f.: (sec(x) + tan(x))*exp(2*x)*(BesselI(0,2*x) - BesselI(1,2*x)). - _Sergei N. Gladkovskii_, Oct 30 2014", "a(n) ~ n! * exp(Pi) * (BesselI(0, Pi) - BesselI(1, Pi)) * 2^(n+2) / Pi^(n+1). - _Vaclav Kotesovec_, Oct 30 2014"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000108, A000736, A109449."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"CoefficientList[Series[E^(2*x) * (BesselI[0,2*x] - BesselI[1,2*x]) * (Sec[x] + Tan[x]),{x,0,20}],x] * Range[0,20]! (* _Vaclav Kotesovec_, Oct 30 2014 after _Sergei N. Gladkovskii_ *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000753 n = sum $ zipWith (*) (a109449_row n) a000108_list\n-- _Reinhard Zumkeller_, Nov 05 2013"},
 "Python" -> {"from itertools import accumulate, count, islice\ndef A000753_gen(): # generator of terms\nblist, c = tuple(), 1\nfor i in count(0):\nyield (blist := tuple(accumulate(reversed(blist),initial=c)))[-1]\nc = c*(4*i+2)//(i+2)\nA000753_list = list(islice(A000753_gen(),30)) # _Chai Wah Wu_, Jun 11 2022"}
|>,
 "CrossReferenceIDs" -> {"A000108", "A000736", "A109449"},
 "PureFunction" -> Function[n, CoefficientList[Series[E^(2*x)*(BesselI[0, 2*x] - BesselI[1, 2*x])*(Sec[x] + Tan[x]), {x, 0, n + 1}], x][[n + 1]]*n!],
 "LLMComment" -> "Boustrophedon transform of Catalan numbers, computed via the e.g.f. (sec(x)+tan(x))*exp(2x)*(BesselI(0,2x)-BesselI(1,2x)) by extracting the n-th Taylor coefficient times n!.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>