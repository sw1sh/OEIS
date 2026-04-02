<|
 "ID" -> "A000289",
 "FormerIDs" -> {"M3316", "N1333"},
 "Revision" -> 66,
 "LastModified" -> "Nov 26 2025 15:59:31",
 "Sequence" -> {1, 4, 7, 31, 871, 756031, 571580604871, 326704387862983487112031, 106735757048926752040856495274871386126283608871, 11392521832807516835658052968328096177131218666695418950023483907701862019030266123104859068031},
 "Name" -> "A nonlinear recurrence: a(n) = a(n-1)^2 - 3*a(n-1) + 3 (for n>1).",
 "Comments" -> {"An infinite coprime sequence defined by recursion. - _Michael Somos_, Mar 14 2004", "This is the special case k=3 of sequences with exact mutual k-residues. In general, a(1)=k+1 and a(n)=min{m | m>a(n-1), mod(m,a(i))=k, i=1,...,n-1}. k=1 gives Sylvester's sequence A000058 and k=2 Fermat sequence A000215. - _Seppo Mustonen_, Sep 04 2005"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"John Cerkan, <a href=\"/A000289/b000289.txt\">Table of n, a(n) for n = 0..12</a>", "A. V. Aho and N. J. A. Sloane, <a href=\"https://www.fq.math.ca/Scanned/11-4/aho-a.pdf\">Some doubly exponential sequences</a>, Fibonacci Quarterly, Vol. 11, No. 4 (1973), pp. 429-437.", "A. V. Aho and N. J. A. Sloane, <a href=\"/A000058/a000058.pdf\">Some doubly exponential sequences</a>, Fibonacci Quarterly, Vol. 11, No. 4 (1973), pp. 429-437 (original plus references that F.Q. forgot to include - see last page!)", "S. W. Golomb, <a href=\"https://www.jstor.org/stable/2311857\">On certain nonlinear recurring sequences</a>, Amer. Math. Monthly 70 (1963), 403-405.", "Romeo Meštrović, <a href=\"https://arxiv.org/abs/1202.3670\">Euclid's theorem on the infinitude of primes: a historical survey of its proofs (300 BC--2012) and another new proof</a>, arXiv preprint arXiv:1202.3670 [math.HO], 2012. - _N. J. A. Sloane_, Jun 13 2012", "Seppo Mustonen, <a href=\"http://www.survo.fi/papers/resseq.pdf\">On integer sequences with mutual k-residues</a>", "Seppo Mustonen, <a href=\"/A000215/a000215.pdf\">On integer sequences with mutual k-residues</a> [Local copy]", "<a href=\"/index/Aa#AHSL\">Index entries for sequences of form a(n+1)=a(n)^2 + ...</a>"},
 "Formulae" -> {"a(n) = A005267(n) + 2 (for n>0).", "a(n) = ceiling(c^(2^n)) + 1 where c = A077141. - _Benoit Cloitre_, Nov 29 2002", "For n>0, a(n) = 3 + Product_{i=0..n-1} a(i). - _Vladimir Shevelev_, Dec 08 2010"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000058."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Join[{1}, RecurrenceTable[{a[n] == a[n-1]^2 - 3*a[n-1] + 3, a[1] == 4}, a, {n, 1, 9}]] (* _Jean-François Alcover_, Feb 06 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=if(n<2,max(0,1+3*n),a(n-1)^2-3*a(n-1)+3)"}
|>,
 "CrossReferenceIDs" -> {"A000058"},
 "PureFunction" -> Function[n, If[n == 0, 1, NestList[#1^2 - 3*#1 + 3 & , 4, n - 1][[-1]]]],
 "LLMComment" -> "Nonlinear recurrence a(n) = a(n-1)^2 - 3*a(n-1) + 3 with a(0)=1, a(1)=4; computed via NestList iteration of the quadratic map.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 10
|>]
|>