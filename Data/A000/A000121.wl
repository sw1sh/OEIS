<|
 "ID" -> "A000121",
 "FormerIDs" -> {"M0249", "N0088"},
 "Revision" -> 46,
 "LastModified" -> "Nov 26 2025 15:59:31",
 "Sequence" -> {1, 2, 2, 3, 3, 3, 4, 3, 4, 5, 4, 5, 4, 4, 6, 5, 6, 6, 5, 6, 4, 5, 7, 6, 8, 7, 6, 8, 6, 7, 8, 6, 7, 5, 5, 8, 7, 9, 9, 8, 10, 7, 8, 10, 8, 10, 8, 7, 10, 8, 9, 9, 7, 8, 5, 6, 9, 8, 11, 10, 9, 12, 9, 11, 13, 10, 12, 9, 8, 12, 10, 12, 12, 10, 12, 8, 9, 12, 10, 13, 11, 9, 12, 9, 10, 11, 8, 9, 6, 6, 10, 9},
 "Name" -> "Number of representations of n as a sum of Fibonacci numbers (1 is allowed twice as a part).",
 "Comments" -> {"Number of partitions into distinct Fibonacci parts (1 counted as two distinct Fibonacci numbers).", "Inverse Euler transform of sequence has generating function sum_{n>0} x^F(n)-x^{2F(n)} where F() is Fibonacci."},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000121/b000121.txt\">Table of n, a(n) for n = 0..6765</a>", "Zai-Qiao Bai and Steven R. Finch, <a href=\"https://www.fq.math.ca/Papers1/54-4/BaiFinch09122016.pdf\">Fibonacci and Lucas Representations</a>, Fibonacci Quart. 54 (2016), no. 4, 319-326. See Table 1 p. 324.", "D. A. Klarner, Representations of N as a sum of distinct elements from special sequences, <a href=\"https://www.fq.math.ca/Scanned/4-4/klarner-a.pdf\">part 1</a>, <a href=\"https://www.fq.math.ca/Scanned/4-4/klarner-b.pdf\">part 2</a>, Fib. Quart., 4 (1966), 289-306 and 322.", "Scott V. Tezlaf, <a href=\"https://arxiv.org/abs/1806.00331\">On ordinal dynamics and the multiplicity of transfinite cardinality</a>, arXiv:1806.00331 [math.NT], 2018. See p. 45."},
 "Formulae" -> {"a(0) = 1; for n >= 1, a(n) = A000119(n) + A000119(n-1). - _Peter Munn_, Jan 19 2018"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000119, A274262, A356874.", "Least inverse is A083853."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _James Sellers_, Jun 18 2000"},
 "MathematicaCode" -> {"imax = 20; p = Product[1+x^Fibonacci[i], {i, 1, imax}]; CoefficientList[p, x][[1 ;; Fibonacci[imax]+1]] (* _Jean-François Alcover_, Feb 04 2016, adapted from Maple *)", "nmax = 91; s=Total/@Subsets[Select[Table[Fibonacci[i], {i, nmax}], # <= nmax &]];", "Table[Count[s, n], {n, 0, nmax}] (* _Robert Price_, Aug 17 2020 *)"},
 "MapleCode" -> {"with(combinat): p := product((1+x^fibonacci(i)), i=1..25): s := series(p,x,1000): for k from 0 to 250 do printf(`%d,`,coeff(s,x,k)) od:"},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=local(A,m,f); if(n<0,0,A=1+x*O(x^n); m=1; while((f=fibonacci(m))<=n,A*=1+x^f; m++); polcoeff(A,n))"}
|>,
 "CrossReferenceIDs" -> {"A000119", "A083853", "A274262", "A356874"},
 "LLMComment" -> "Representations as sum of distinct Fibonacci numbers (1 twice). GF: Prod(1+x^F_i). Ref: OEIS.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Module[{fibs, p, maxf = 30}, fibs = Select[Table[Fibonacci[i], {i, 1, maxf}], #1 <= n & ]; p = Product[1 + x^f, {f, fibs}]; Coefficient[p, x, n]]],
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 92
|>]
|>