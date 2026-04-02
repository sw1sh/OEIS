<|
 "ID" -> "A000089",
 "FormerIDs" -> {},
 "Revision" -> 110,
 "LastModified" -> "Feb 05 2026 20:03:51",
 "Sequence" -> {1, 1, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 2, 2, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 2, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 2, 2, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 4, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0},
 "Name" -> "Number of solutions to x^2 + 1 == 0 (mod n).",
 "Comments" -> {"Number of elliptic points of order 2 for GAMMA_0(n).", "The Dirichlet inverse, 1, -1, 0, 1, -2, 0, 0, -1, 0, 2, 0, 0, -2, 0,.. seems to equal A091400, apart from signs. - _R. J. Mathar_, Jul 15 2010 [This conjecture is correct. - _Isaac Saffold_, Feb 02 2026]", "Shadow transform of A002522. - _Michel Marcus_, Jun 06 2013", "a(n) != 0 iff n in A008784. - _Joerg Arndt_, Mar 26 2014", "For n > 1, number of positive solutions to n = a^2 + b^2 such that gcd(a, b) = 1. - _Haehun Yang_, Mar 20 2022"},
 "References" -> {"Michael Baake, \"Solution of the coincidence problem in dimensions d <= 4\", in R. V. Moody, ed., Mathematics of Long-Range Aperiodic Order, Kluwer, 1997, pp. 9-44.", "Goro Shimura, Introduction to the Arithmetic Theory of Automorphic Functions, Princeton, 1971, see p. 25, Eq. (2)."},
 "Links" -> {"Seiichi Manyama, <a href=\"/A000089/b000089.txt\">Table of n, a(n) for n = 1..10000</a> (terms 1..2000 from T. D. Noe)", "Michael Baake, <a href=\"https://arxiv.org/abs/math/0605222\">Solution of the coincidence problem in dimensions d <= 4</a>, arxiv:math/0605222 [math.MG] (2006).", "Michael Baake and Uwe Grimm, <a href=\"https://citeseerx.ist.psu.edu/document?repid=rep1&amp;type=pdf&amp;doi=8f8b9f732b38349f5a0a6ca1cf48c2512ea0bad9\">Quasicrystalline combinatorics</a>, 2002.", "Harriet Fell, Morris Newman, and Edward Ordman, <a href=\"http://archive.org/details/jresv67Bn1p61\">Tables of genera of groups of linear fractional transformations</a>, J. Res. Nat. Bur. Standards Sect. B 67B 1963 61-68.", "Steven R. Finch and Pascal Sebah, <a href=\"https://arxiv.org/abs/math/0604465\">Squares and Cubes Modulo n</a>, arXiv:math/0604465 [math.NT], 2006-2016.", "John S. Rutherford, <a href=\"http://dx.doi.org/10.1107/S010876730804333X\">Sublattice enumeration. IV. Equivalence classes of plane sublattices by parent Patterson symmetry and colour lattice group type</a>, Acta Cryst. (2009). A65, 156-163. [See Table 4].", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "László Tóth, <a href=\"https://cs.uwaterloo.ca/journals/JIS/VOL17/Toth/toth12.html\">Counting Solutions of Quadratic Congruences in Several Variables Revisited</a>, J. Int. Seq. 17 (2014), Article 14.11.6."},
 "Formulae" -> {"a(n) = 0 if 4|n, else a(n) = Product_{ p | N } (1 + Legendre(-1, p) ), where we use the definition that Legendre(-1, 2) = 0, Legendre(-1, p) = 1 if p == 1 mod 4, = -1 if p == 3 mod 4. This is Shimura's definition, which is different from Maple's.", "Dirichlet g.f.: (1+2^(-s))*Product (1+p^(-s))/(1-p^(-s)) (p=1 mod 4).", "Multiplicative with a(p^e) = 1 if p = 2 and e = 1; 0 if p = 2 and e > 1; 2 if p == 1 (mod 4); 0 if p == 3 (mod 4). - _David W. Wilson_, Aug 01 2001", "a(3*n) = a(4*n) = a(4*n + 3) = 0. a(4*n + 1) = A031358(n). - _Michael Somos_, Mar 24 2012", "Asymptotic mean: Limit_{m->oo} (1/m) * Sum_{k=1..m} a(k) = 3/(2*Pi) = 0.477464... (A093582). - _Amiram Eldar_, Oct 11 2022"},
 "Examples" -> {"G.f. = x + x^2 + 2*x^5 + 2*x^10 + 2*x^13 + 2*x^17 + 2*x^25 + 2*x^26 + 2*x^29 + ..."},
 "CrossReferences" -> {"Cf. A031358, A027748, A124010, A000095, A006278 (positions of records), A002654, A093582."},
 "Keywords" -> {"nonn", "nice", "mult"},
 "Offset" -> {1, 5},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Array[ Function[ n, If[ EvenQ[ n ] || Mod[ n, 3 ]==2, 0, Count[ Array[ Mod[ #^2+1, n ]&, n, 0 ], 0 ] ] ], 84 ]", "a[ n_] := If[ n < 1, 0, Length @ Select[ (#^2 + 1)/n & /@ Range[n], IntegerQ]]; (* _Michael Somos_, Aug 15 2015 *)", "a[n_] := a[n] = Product[{p, e} = pe; Which[p<3 && e==1, 1, p==2 && e>1, 0, Mod[p, 4]==1, 2, Mod[p, 4]==3, 0, True, a[p^e]], {pe, FactorInteger[n]}]; Array[a, 105] (* _Jean-François Alcover_, Oct 18 2018, after _David W. Wilson_ *)"},
 "MapleCode" -> {"with(numtheory); A000089 := proc (n) local i, s; if modp(n,4) = 0 then RETURN(0) fi; s := 1; for i in divisors(n) do if isprime(i) and i > 2 then s := s*(1+eval(legendre(-1,i))) fi od; s end: # _Gene Ward Smith_, May 22 2006"},
 "OtherCode" -> <|
 "PARI" -> {"{a(n) = if( n<1, 0, sum( x=0, n-1, (x^2 + 1)%n==0))}; \\\\ _Michael Somos_, Mar 24 2012", "a(n)=my(o=valuation(n,2),f);if(o>1,0,n>>=o;f=factor(n)[,1]; prod(i=1,#f,kronecker(-1,f[i])+1)) \\\\ _Charles R Greathouse IV_, Jul 08 2013"},
 "Haskell" -> {"a000089 n = product $ zipWith f (a027748_row n) (a124010_row n) where\nf 2 e = if e == 1 then 1 else 0\nf p _ = if p `mod` 4 == 1 then 2 else 0\n-- _Reinhard Zumkeller_, Mar 24 2012"},
 "Python" -> {"from math import prod\nfrom sympy import primefactors\ndef A000089(n): return prod(1 if p==2 else 2 if p&3==1 else 0 for p in primefactors(n)) if n&3 else 0 # _Chai Wah Wu_, Oct 13 2024"}
|>,
 "CrossReferenceIDs" -> {"A000095", "A002654", "A006278", "A027748", "A031358", "A093582", "A124010"},
 "FormattedWLCode" -> <|
 "DownValues" -> {HoldForm[a[n_] := If[n < 1, 0, Length[Select[((#1^2 + 1)/n & ) /@ Range[n], IntegerQ]]]], HoldForm[a[n_] := a[n] = Product[{p, e} = pe; Which[p < 3 && e == 1, 1, p == 2 && e > 1, 0, Mod[p, 4] == 1, 2, Mod[p, 4] == 3, 0, True, a[p^e]], {pe, FactorInteger[n]}]; Array[a, 105]]},
 "PureFunction" -> {HoldForm[Array[Function[n, If[EvenQ[n] || Mod[n, 3] == 2, 0, Count[Array[Mod[#1^2 + 1, n] & , n, 0], 0]]], 84]]}
|>,
 "PureFunction" -> Function[n, Length[Select[Range[n], Mod[#1^2 + 1, n] == 0 & ]]],
 "LLMComment" -> "Number of solutions to x^2 + 1 = 0 (mod n). Direct enumeration.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 105
|>]
|>