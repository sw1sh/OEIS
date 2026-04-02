<|
 "ID" -> "A000743",
 "FormerIDs" -> {"M3852", "N1577"},
 "Revision" -> 42,
 "LastModified" -> "Nov 26 2025 15:59:31",
 "Sequence" -> {1, 5, 15, 35, 70, 125, 210, 325, 495, 700, 1000, 1330, 1820, 2305, 3060, 3750, 4830, 5775, 7315, 8490, 10625, 12155, 14880, 16835, 20475, 22620, 27405, 30100, 35750, 39100, 46360, 49655, 58905, 62985, 73320, 78340, 91390, 95720, 111930, 117425},
 "Name" -> "Number of compositions of n into 5 ordered relatively prime parts.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Marius A. Burtea, <a href=\"/A000743/b000743.txt\">Table of n, a(n) for n = 5..10000</a>", "H. W. Gould, <a href=\"https://www.fq.math.ca/Scanned/2-4/gould.pdf\">Binomial coefficients, the bracket function and compositions with relatively prime summands</a>, Fib. Quart. 2(4) (1964), 241-260.", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>"},
 "Formulae" -> {"Möbius transform of binomial(n-1, 4).", "G.f.: Sum_{k>=1} mu(k) * x^(5*k) / (1 - x^k)^5. - _Ilya Gutkovskiy_, Feb 05 2020"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000741, A000742, A023031, A023032, A023033, A023034, A023035."},
 "Keywords" -> {"nonn"},
 "Offset" -> {5, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Offset changed to 5 by _Ilya Gutkovskiy_, Feb 05 2020"},
 "MathematicaCode" -> {"a[n_] := Sum[Boole[Divisible[n, k]] MoebiusMu[n/k] Binomial[k - 1, 4], {k, 1, n}]; Table[a[n], {n, 5, 52}] (* _Jean-François Alcover_, Feb 11 2016 *)"},
 "MapleCode" -> {"with(numtheory):", "a:= n-> add(mobius(n/d)*binomial(d-1, 4), d=divisors(n)):", "seq(a(n), n=5..50);  # _Alois P. Heinz_, Feb 05 2020"},
 "OtherCode" -> <|
 "Magma" -> {"[&+[MoebiusMu(n div d)*Binomial(d-1, 4):d in Divisors(n)]:n in[5..44]]; // _Marius A. Burtea_, Feb 08 2020"}
|>,
 "CrossReferenceIDs" -> {"A000741", "A000742", "A023031", "A023032", "A023033", "A023034", "A023035"},
 "PureFunction" -> Function[n, Sum[If[Divisible[n, k], MoebiusMu[n/k]*Binomial[k - 1, 4], 0], {k, 1, n}]],
 "LLMComment" -> "Counts compositions of n into 5 ordered relatively prime parts using the Mobius transform of binomial(n-1,4), summing over divisors of n.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 40
|>]
|>