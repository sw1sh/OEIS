<|
 "ID" -> "A000057",
 "FormerIDs" -> {"M0856", "N0326"},
 "Revision" -> 117,
 "LastModified" -> "Nov 26 2025 15:59:30",
 "Sequence" -> {2, 3, 7, 23, 43, 67, 83, 103, 127, 163, 167, 223, 227, 283, 367, 383, 443, 463, 467, 487, 503, 523, 547, 587, 607, 643, 647, 683, 727, 787, 823, 827, 863, 883, 887, 907, 947, 983, 1063, 1123, 1163, 1187, 1283, 1303, 1327, 1367, 1423, 1447, 1487, 1543, 1567, 1583},
 "Name" -> "Primes that divide at least one term in every Fibonacci sequence.",
 "Comments" -> {"Here a Fibonacci sequence is a sequence which begins with any two integers and continues using the rule s(n+2) = s(n+1) + s(n). These primes divide at least one number in each such sequence. - _Don Reble_, Dec 15 2006", "Primes p such that the smallest positive m for which Fibonacci(m) == 0 (mod p) is m = p + 1. In other words, the n-th prime p is in this sequence iff A001602(n) = p + 1. - _Max Alekseyev_, Nov 23 2007", "Cubre and Rouse comment that this sequence is not known to be infinite. - _Charles R Greathouse IV_, Jan 02 2013", "Number of terms up to 10^n: 3, 7, 38, 249, 1894, 15456, 130824, 1134404, 10007875, 89562047, .... - _Charles R Greathouse IV_, Nov 19 2014", "These are also the fixed points of sequence A213648 which gives the minimal number of 1's such that n*[n; 1,..., 1, n] = [x; ..., x], where [...] denotes simple continued fractions. - _M. F. Hasler_, Sep 15 2015", "It appears that for n >= 2, all first differences are congruent to 0 (mod 4). - _Christopher Hohl_, Dec 28 2018", "The comment above is equivalent to a(n) == 3 (mod 4) for n >= 2. This is indeed correct. Actually it can be proved that a(n) == 3, 7 (mod 20) for n >= 2. Let p != 2, 5 be a prime, then: A001175(p) divides (p - 1)/2 if p == 1, 9 (mod 20); p - 1 if p == 11, 19 (mod 20); (p + 1)/2 if p == 13, 17 (mod 20). So the remaining cases are p == 3, 7 (mod 20). - _Jianing Song_, Dec 29 2018"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Daniel Mondot, <a href=\"/A000057/b000057.txt\">Table of n, a(n) for n = 1..10000</a> (terms 1..160 by Christian G. Bower and 161..1000 by T. D. Noe)", "U. Alfred, <a href=\"https://www.fq.math.ca/Scanned/2-1/alfred2.pdf\">Primes which are factors of all Fibonacci sequences</a>, Fib. Quart., 2 (1964), 33-38.", "B. Avila and T. Khovanova, <a href=\"https://arxiv.org/abs/1403.4614\">Free Fibonacci Sequences</a>, arXiv preprint arXiv:1403.4614 [math.NT], 2014 and <a href=\"https://cs.uwaterloo.ca/journals/JIS/VOL17/Avila/avila4.html\">J. Int. Seq. 17 (2014) # 14.8.5</a>.", "D. M. Bloom, <a href=\"https://www.jstor.org/stable/2315029\">On periodicity in generalized Fibonacci sequences</a>, Am. Math. Monthly 72 (8) (1965) 856-861.", "H. E. A. Campbell and David L. Wehlau, <a href=\"https://doi.org/10.1016/j.ffa.2023.102198\">Zigzag polynomials, Artin's conjecture and trinomials</a>, Finite Fields and Their Applications (2023) Vol. 89, 102198.", "Paul Cubre and Jeremy Rouse, <a href=\"https://arxiv.org/abs/1212.6221\">Divisibility properties of the Fibonacci entry point</a>, arXiv:1212.6221 [math.NT], 2012.", "Ron Knott, <a href=\"http://www.maths.surrey.ac.uk/hosted-sites/R.Knott/Fibonacci/fibGen.html\">General Fibonacci Series</a>.", "Rishi Kumar, <a href=\"https://arxiv.org/abs/2406.05890\">Kepler Sets of Second-Order Linear Recurrence Sequences Over Q_p</a>, arXiv:2406.05890 [math.NT], 2024. See pp. 2, 7.", "N. J. A. Sloane, <a href=\"/A115004/a115004.txt\">Families of Essentially Identical Sequences</a>, Mar 24 2021 (Includes this sequence)."},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Subsequence of A064414.", "Cf. A001175, A001602, A079346, A106535, A213648, A389401, A232656."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Don Reble_, Nov 14 2006", "Name clarified by _Daniel Mondot_, Oct 12 2025"},
 "MathematicaCode" -> {"Select[Prime[Range[1000]], Function[p, a=0; b=1; n=1; While[b != 0, t=b; b = Mod[(a+b), p]; a=t; n++]; n>p]] (* _Jean-François Alcover_, Aug 05 2018, after _Charles R Greathouse IV_ *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"select(p->my(a=0,b=1,n=1,t);while(b,t=b;b=(a+b)%p; a=t; n++); n>p, primes(1000)) \\\\ _Charles R Greathouse IV_, Jan 02 2013", "is(p)=fordiv(p-1,d,if(((Mod([1,1;1,0],p))^d)[1,2]==0,return(0)));fordiv(p+1,d,if(((Mod([1,1;1,0],p))^d)[1,2]==0,return(d==p+1 && isprime(p)))) \\\\ _Charles R Greathouse IV_, Jan 02 2013", "is(p)=if((p-2)%5>1, return(0)); my(f=factor(p+1)); for(i=1, #f~, if((Mod([1, 1; 1, 0], p)^((p+1)/f[i, 1]))[1, 2]==0, return(0))); isprime(p) \\\\ _Charles R Greathouse IV_, Nov 19 2014"}
|>,
 "CrossReferenceIDs" -> {"A001175", "A001602", "A064414", "A079346", "A106535", "A213648", "A232656", "A389401"},
 "FormattedWLCode" -> <|
 "Other" -> {HoldForm[Select[Prime[Range[1000]], Function[p, a = 0; b = 1; n = 1; While[b != 0, t = b; b = Mod[a + b, p]; a = t; n++]; n > p]]]}
|>,
 "PureFunction" -> Function[n, Module[{primes, p, a, b, t, k, count}, primes = {}; p = 2; count = 0; While[count < n, a = 0; b = 1; k = 1; While[b != 0, t = b; b = Mod[a + b, p]; a = t; k++]; If[k > p, AppendTo[primes, p]; count++]; p = NextPrime[p]]; Last[primes]][NestWhile[NextPrime, If[n == 1, 2, NextPrime[(#1[[n - 1]] & ) @@ {2}]], True, 1, Infinity]]],
 "LLMComment" -> "Primes p where the Fibonacci entry point (rank of apparition) equals p+1; computed by iterating primes and checking when the Fibonacci sequence mod p first returns 0 at position > p.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 52,
 "Errors" -> {"a(1) expected 2 got {'__type': '2', 'value': '2[2]'}", "a(2) expected 3 got {'__type': '3', 'value': '3[NextPrime[2[[1]]]]'}", "a(3) expected 7 got {'__type': '7', 'value': '7[NextPrime[2[[2]]]]'}", "a(4) expected 23 got {'__type': '23', 'value': '23[NextPrime[2[[3]]]]'}", "a(5) expected 43 got {'__type': '43', 'value': '43[NextPrime[2[[4]]]]'}", "a(6) expected 67 got {'__type': '67', 'value': '67[NextPrime[2[[5]]]]'}", "a(7) expected 83 got {'__type': '83', 'value': '83[NextPrime[2[[6]]]]'}", "a(8) expected 103 got {'__type': '103', 'value': '103[NextPrime[2[[7]]]]'}", "a(9) expected 127 got {'__type': '127', 'value': '127[NextPrime[2[[8]]]]'}", "a(10) expected 163 got {'__type': '163', 'value': '163[NextPrime[2[[9]]]]'}"}
|>]
|>