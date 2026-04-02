<|
 "ID" -> "A000353",
 "FormerIDs" -> {},
 "Revision" -> 36,
 "LastModified" -> "Jan 20 2024 03:53:00",
 "Sequence" -> {7, 23, 47, 59, 167, 179, 263, 383, 503, 863, 887, 983, 1019, 1367, 1487, 1619, 1823, 2063, 2099, 2207, 2447, 2459, 2579, 2819, 2903, 3023, 3167, 3623, 3779, 3863, 4007, 4127, 4139, 4259, 4703, 5087, 5099, 5807, 5927, 5939, 6047, 6659, 6779, 6899, 6983, 7247},
 "Name" -> "Primes p == 7, 19, 23 (mod 40) such that (p-1)/2 is also prime.",
 "Comments" -> {"The decimal expansion of 1/a(n) will produce a stream of a(n)-1 pseudo-random digits. - _Reinhard Zumkeller_, Feb 10 2009", "The condition in the name is sufficient for primes p such that the decimal expansion of 1/p recurs after p-1 digits, which is the maximum-possible cycle length. - _Robert A. J. Matthews_, Oct 31 2023"},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000353/b000353.txt\">Table of n, a(n) for n = 1..1000</a>", "Robert A. J. Matthews, <a href=\"https://www.researchgate.net/publication/266728416_Maximally_periodic_reciprocals\">Maximally periodic reciprocals</a>, Bull. Institute of Mathematics and Its Applications, vol. 28, p. 147-148, 1992.", "Wikipedia, <a href=\"http://en.wikipedia.org/wiki/Sophie_Germain_prime\">Sophie Germain prime</a>", "<a href=\"/index/1#1overn\">Index entries for sequences related to decimal expansion of 1/n.</a>"},
 "Formulae" -> {"a(n) = 2*A000355(n)+1. - _Reinhard Zumkeller_, Feb 10 2009"},
 "Examples" -> {},
 "CrossReferences" -> {"Subset of A005385.", "Subsequence of A001913, A006883."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_Robert A. J. Matthews_",
 "Extensions" -> {"More terms from _Reinhard Zumkeller_, Feb 10 2009"},
 "MathematicaCode" -> {"Select[Prime[Range[1000]], MatchQ[Mod[#, 40], 7|19|23] && PrimeQ[(#-1)/2]&] (* _Jean-François Alcover_, Feb 07 2016 *)"},
 "MapleCode" -> {"q:= p-> irem(p, 40) in {7, 19, 23} and andmap(isprime, [p, (p-1)/2]):", "select(q, [$1..10000])[];  # _Alois P. Heinz_, Oct 31 2023"},
 "OtherCode" -> <|
 "PARI" -> {"is(n)=my(k=n%40); (k==7||k==19||k==23) && isprime(n\\2) && isprime(n) \\\\ _Charles R Greathouse IV_, Nov 20 2014"}
|>,
 "CrossReferenceIDs" -> {"A001913", "A005385", "A006883"},
 "PureFunction" -> Function[n, Select[Prime[Range[10000]], MatchQ[Mod[#1, 40], 7 | 19 | 23] && PrimeQ[(#1 - 1)/2] & ][[n]]],
 "LLMComment" -> "Returns primes p congruent to 7, 19, or 23 mod 40 where (p-1)/2 is also prime (safe primes with additional congruence condition), computed by filtering primes.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 46
|>]
|>