<|
 "ID" -> "A000385",
 "FormerIDs" -> {"M4113", "N1708"},
 "Revision" -> 75,
 "LastModified" -> "Jan 15 2026 10:22:16",
 "Sequence" -> {1, 6, 17, 38, 70, 116, 185, 258, 384, 490, 686, 826, 1124, 1292, 1705, 1896, 2491, 2670, 3416, 3680, 4602, 4796, 6110, 6178, 7700, 7980, 9684, 9730, 12156, 11920, 14601, 14752, 17514, 17224, 21395, 20406, 24590, 24556, 28920, 27860, 34112, 32186, 38674, 37994, 43980, 42136, 51646, 47772, 56749, 55500, 64316, 60606, 73420, 67956, 80500, 77760, 88860, 83810, 102284, 92690, 108752, 105236, 120777, 112672, 135120, 123046, 145194, 138656, 157512, 146580, 177515, 159396, 185744, 179122},
 "Name" -> "Convolution of A000203 with itself.",
 "Comments" -> {"Convolution of A340793 and A024916. - _Omar E. Pol_, Feb 17 2021"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence).", "Jacques Touchard, On prime numbers and perfect numbers, Scripta Math., 129 (1953), 35-39."},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000385/b000385.txt\">Table of n, a(n) for n = 1..10000</a>", "Nicolae Ciprian Bonciocat, <a href=\"http://www.hms.gr/apothema/?s=sa&amp;i=762\">Congruences for the Convolution of Divisor sum function</a>, Bull. Greek Math. Soc., Vol 47 (2003), pp. 19-29.", "MathOverflow, <a href=\"https://mathoverflow.net/questions/310735/searching-for-a-proof-for-a-series-identity\">Searching for a proof for a series identity</a>.", "Srinivasa Ramanujan, <a href=\"http://ramanujan.sirinudi.org/Volumes/published/ram18.pdf\">On certain arithmetical functions</a>, Transactions of the Cambridge Philosophical Society, 22, No.9 (1916), 169- 184 (see Table IV, line 1).", "Jacques Touchard, <a href=\"/A000385/a000385.pdf\">On prime numbers and perfect numbers</a>, Scripta Math., 129 (1953), 35-39. [Annotated scanned copy]"},
 "Formulae" -> {"a(n) = Sum_{k=1..n} A000203(k)*A000203(n-k+1).", "G.f.: (1/x)*(Sum_{k>=1} k*x^k/(1 - x^k))^2. - _Ilya Gutkovskiy_, Nov 10 2016", "a(5*n+1)==0 (mod 5) and a(7*n+6)==0 (mod 7). See Bonciocat link. - _Michel Marcus_, Nov 10 2016", "a(n) = (5/12)*A001158(n+1) - ((5+6*n)/12)*A000203(n+1). - _Robert Israel_, Sep 17 2018", "Sum_{k=1..n} a(k) ~ Pi^4 * n^4 / 864. - _Vaclav Kotesovec_, Apr 02 2019"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000203, A024916, A001158, A340793.", "Column k=2 of A319083 (shifted)."},
 "Keywords" -> {"nonn", "easy", "look"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Nov 14 2010"},
 "MathematicaCode" -> {"a[n_] := Sum[DivisorSigma[1, k] DivisorSigma[1, n-k+1], {k, 1, n}];", "Array[a, 100] (* _Jean-François Alcover_, Aug 01 2018 *)"},
 "MapleCode" -> {"f:= n -> 5/12*numtheory:-sigma[3](n+1)-(5+6*n)/12*numtheory:-sigma(n+1):", "map(f, [$1..100]); # _Robert Israel_, Sep 17 2018"},
 "OtherCode" -> <|
 "Haskell" -> {"a000385 n = sum $ zipWith (*) sigmas $ reverse sigmas where\nsigmas = take n a000203_list\n-- _Reinhard Zumkeller_, Sep 20 2011"},
 "PARI" -> {"a(n) = sum(k=1, n, sigma(k)*sigma(n-k+1)); \\\\ _Michel Marcus_, Nov 10 2016", "a(n) = my(f = factor(n+1)); (5 * sigma(f, 3) - (6*n + 5) * sigma(f)) / 12; \\\\ _Amiram Eldar_, Jan 04 2025"},
 "Python" -> {"from math import prod\nfrom sympy import factorint\ndef A000385(n):\nf = factorint(n+1).items()\nreturn(5*prod((p**(3*(e+1))-1)//(p**3-1) for p,e in f)-(5+6*n)*prod((p**(e+1)-1)//(p-1) for p, e in f))//12 # _Chai Wah Wu_, Jul 25 2024"}
|>,
 "CrossReferenceIDs" -> {"A000203", "A001158", "A024916", "A319083", "A340793"},
 "PureFunction" -> Function[n, Sum[DivisorSigma[1, k]*DivisorSigma[1, n - k + 1], {k, 1, n}]],
 "LLMComment" -> "Computes the convolution of the sum-of-divisors function (sigma_1) with itself: a(n) = Sum_{k=1..n} sigma(k)*sigma(n-k+1), using a direct summation approach.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 74
|>]
|>