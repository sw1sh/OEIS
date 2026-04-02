<|
 "ID" -> "A000849",
 "FormerIDs" -> {},
 "Revision" -> 76,
 "LastModified" -> "Dec 31 2025 13:56:54",
 "Sequence" -> {0, 1, 3, 10, 46, 343, 3248, 42331, 646029, 12283531, 300369796, 8028643010, 259488750744, 9414916809095, 362597750396740, 15397728527812858, 742238179058722891, 40068968501510691894, 2251262473052300960826, 139566579945945392719413},
 "Name" -> "Number of primes <= product of first n primes, A002110(n).",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"David Baugh, <a href=\"/A000849/b000849.txt\">Table of n, a(n) for n = 0..19</a> (terms n = 18..19 found using Kim Walisch's primecount program).", "Romeo Mestrovic, <a href=\"https://arxiv.org/abs/1211.4571\">An elementary proof of an estimate for a number of primes less than the product of the first n primes</a>, arXiv:1211.4571 [math.NT], 2012.", "C. D. Pruitt, <a href=\"http://web.archive.org/web/20120117034148/http://mathematical.com/mathprimorialproof.html\">A Theorem & Proof on the Density of Primes Utilizing Primorials</a>", "Tomás Oliveira e Silva, <a href=\"http://sweet.ua.pt/tos/primes.html\">Tables of values of pi(x) and of pi2(x)</a>"},
 "Formulae" -> {"a(n) = A000720(A002110(n)). - _Michel Marcus_, Aug 25 2014"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000720, A002110, A003604, A066264, A072236 (first differences)."},
 "Keywords" -> {"nonn", "hard"},
 "Offset" -> {0, 3},
 "Author" -> "James D. Ausfahl, gandalf(AT)hrn.office.ssi.net",
 "Extensions" -> {"More terms from _David W. Wilson_", "a(10)-a(13) from _Paul Zimmermann_", "a(14)-a(15) from _Donovan Johnson_, Mar 01 2010", "a(16)-a(17) from _Henri Lifchitz_, Aug 25 2014", "a(18)-a(19) from _David Baugh_, Sep 29 2020"},
 "MathematicaCode" -> {"a=1; Table[a=a*Prime[n]; PrimePi[a], {n, 12}]", "Join[{0},PrimePi/@FoldList[Times,Prime[Range[12]]]] (* _Harvey P. Dale_, Jan 28 2019 *)"},
 "MapleCode" -> {"seq(numtheory:-pi(mul(ithprime(i),i=1..n)),n=0..10); # _Robert Israel_, Aug 25 2014"},
 "OtherCode" -> <|
 "PARI" -> {"t=1;forprime(p=2,66,print1(primepi(t),\", \");t*=p); \\\\ _Joerg Arndt_, Aug 25 2014"},
 "SageMath" -> {"[prime_pi(sloane.A002110(n)) for n in range (14)] # _Giuseppe Coppoletta_, Mar 02 2015"}
|>,
 "CrossReferenceIDs" -> {"A000720", "A002110", "A003604", "A066264", "A072236"},
 "PureFunction" -> Function[n, If[n == 0, 0, PrimePi[Product[Prime[k], {k, 1, n}]]]],
 "LLMComment" -> "Counts primes up to the n-th primorial (product of first n primes); uses PrimePi applied to the primorial computed via Product of primes.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 20,
 "Errors" -> {"a(13) expected 9414916809095 got {'__type': 'PrimePi', 'value': 'PrimePi[304250263527210]'}", "a(14) expected 362597750396740 got {'__type': 'PrimePi', 'value': 'PrimePi[13082761331670030]'}", "a(15) expected 15397728527812858 got {'__type': 'PrimePi', 'value': 'PrimePi[614889782588491410]'}", "a(16) expected 742238179058722891 got {'__type': 'PrimePi', 'value': 'PrimePi[32589158477190044730]'}", "a(17) expected 40068968501510691894 got {'__type': 'PrimePi', 'value': 'PrimePi[1922760350154212639070]'}", "a(18) expected 2251262473052300960826 got {'__type': 'PrimePi', 'value': 'PrimePi[117288381359406970983270]'}", "a(19) expected 139566579945945392719413 got {'__type': 'PrimePi', 'value': 'PrimePi[7858321551080267055879090]'}"}
|>]
|>