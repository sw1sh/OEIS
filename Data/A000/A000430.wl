<|
 "ID" -> "A000430",
 "FormerIDs" -> {},
 "Revision" -> 68,
 "LastModified" -> "Aug 09 2024 15:14:23",
 "Sequence" -> {2, 3, 4, 5, 7, 9, 11, 13, 17, 19, 23, 25, 29, 31, 37, 41, 43, 47, 49, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 121, 127, 131, 137, 139, 149, 151, 157, 163, 167, 169, 173, 179, 181, 191, 193, 197, 199, 211, 223},
 "Name" -> "Primes and squares of primes.",
 "Comments" -> {"Also numbers n such that the product of proper divisors is < n.", "See A050216 for lengths of blocks of consecutive primes. - _Reinhard Zumkeller_, Sep 23 2011", "Numbers q > 1 such that d(q) < 4. Numbers k such that the number of ways of writing k = m + t is equal to the number of ways of writing k = r*s, where m|t and r|s. - _Juri-Stepan Gerasimov_, Oct 14 2017", "Called multiplicatively deficient numbers by Chau (2004). - _Amiram Eldar_, Jun 29 2022"},
 "References" -> {"F. Smarandache, Definitions solved and unsolved problems, conjectures and theorems in number theory and geometry, edited by M. Perez, Xiquan Publishing House 2000", "F. Smarandache, Sequences of Numbers Involved in Unsolved Problems, Hexis, Phoenix, 2006."},
 "Links" -> {"T. D. Noe, <a href=\"/A000430/b000430.txt\">Table of n, a(n) for n = 1..1000</a>", "William Chau, <a href=\"https://www.jstor.org/stable/24340619\">The tau, sigma, rho functions, and some related numbers</a>, Pi Mu Epsilon Journal, Vol. 11, No. 10 (Spring 2004), pp. 519-534; <a href=\"http://www.pme-math.org/journal/issues/PMEJ.Vol.11.No10.pdf\">entire issue</a>.", "F. Smarandache, <a href=\"http://www.gallup.unm.edu/~smarandache/Sequences-book.pdf\">Sequences of Numbers Involved in Unsolved Problems</a>."},
 "Formulae" -> {"A084114(a(n)) = 0, see also A084110. - _Reinhard Zumkeller_, May 12 2003", "A109810(a(n)) = 2. - _Reinhard Zumkeller_, May 24 2010", "A010051(a(n)) + A010055(a(n))*A064911(a(n)) = 1;", "A056595(a(n)) = 1. - _Reinhard Zumkeller_, Aug 15 2011", "A032741(a(n)) = A046951(a(n)); A293575(a(n)) = 0. - _Juri-Stepan Gerasimov_, Oct 14 2017", "The number of terms not exceeding x is N(x) ~ (x + 2*sqrt(x))/log(x) (Chau, 2004). - _Amiram Eldar_, Jun 29 2022"},
 "Examples" -> {},
 "CrossReferences" -> {"Union of A000040 and A001248.", "Cf. A007422, A010051, A010055, A032741, A046951, A050216, A056595, A058080, A064911, A084110, A084114, A293575."},
 "Keywords" -> {"nonn", "easy", "nice"},
 "Offset" -> {1, 1},
 "Author" -> "R. Muller",
 "Extensions" -> {},
 "MathematicaCode" -> {"nn = 223; t = Union[Prime[Range[PrimePi[nn]]], Prime[Range[PrimePi[Sqrt[nn]]]]^2] (* _T. D. Noe_, Apr 11 2011 *)", "Module[{upto=250,prs},prs=Prime[Range[PrimePi[upto]]];Select[Join[ prs,prs^2], #<=upto&]]//Sort (* _Harvey P. Dale_, Oct 08 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000430 n = a000430_list !! (n-1)\na000430_list = m a000040_list a001248_list where\nm (x:xs) (y:ys) | x < y = x : m xs (y:ys)\n| x > y = y : m (x:xs) ys\n-- _Reinhard Zumkeller_, Sep 23 2011"},
 "PARI" -> {"is(n)=isprime(n) || (issquare(n,&n) && isprime(n)) \\\\ _Charles R Greathouse IV_, Sep 04 2013"},
 "Python" -> {"from math import isqrt\nfrom sympy import primepi\ndef A000430(n):\ndef f(x): return n+x-primepi(x)-primepi(isqrt(x))\nm, k = n, f(n)\nwhile m != k:\nm, k = k, f(k)\nreturn int(m) # _Chai Wah Wu_, Aug 09 2024"}
|>,
 "CrossReferenceIDs" -> {"A000040", "A001248", "A007422", "A010051", "A010055", "A032741", "A046951", "A050216", "A056595", "A058080", "A064911", "A084110", "A084114", "A293575"},
 "PureFunction" -> Function[n, Sort[Join[Prime[Range[PrimePi[Prime[n]^2]]], Prime[Range[PrimePi[Prime[n]]]]^2]][[n]]],
 "LLMComment" -> "Returns the n-th element of the sorted union of primes and squares of primes, computed by merging both sets up to a sufficient bound and sorting.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 54
|>]
|>