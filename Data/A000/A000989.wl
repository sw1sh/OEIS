<|"ID" -> "A000989", "Sequence" -> {0, 0, 1, 0, 0, 2, 1, 1, 2, 0, 0, 1, 0, 0, 
   3, 2, 2, 3, 1, 1, 2, 1, 1, 3, 2, 2, 3, 0, 0, 1, 0, 0, 2, 1, 1, 2, 0, 0, 1, 
   0, 0, 4, 3, 3, 4, 2, 2, 3, 2, 2, 4, 3, 3, 4, 1, 1, 2, 1, 1, 3, 2, 2, 3, 1, 
   1, 2, 1, 1, 4, 3, 3, 4, 2, 2, 3, 2, 2, 4, 3, 3}, 
 "Name" -> "3-adic valuation of binomial(2*n, n): largest k such that 3^k \
divides binomial(2*n, n).", "Comments" -> {"a(n) = 0 if and only if n is in \
A005836. - _Charles R Greathouse IV_, May 19 2013", 
   "sign(a(n+1) - a(n)) is repeat [0, 1, -1]. - _Filip Zaludek_, Oct 29 2016"\
, "By Kummer's theorem, number of carries when adding n + n in base 3. - \
_Robert Israel_, Oct 30 2016"}, "References" -> {}, 
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000989/b000989.txt\">Table of n, \
a(n) for n = 0..2000</a>", "Michael Gilleland, <a \
href=\"/selfsimilar.html\">Some Self-Similar Integer Sequences</a>.", "E. E. \
Kummer, <a \
href=\"https://doi.org/10.1515/crll.1852.44.93\">\[CapitalUDoubleDot]ber die \
Erg\[ADoubleDot]nzungss\[ADoubleDot]tze zu den allgemeinen \
Reciprocit\[ADoubleDot]tsgesetzen</a>, Journal f\[UDoubleDot]r die reine und \
angewandte Mathematik, Vol. 44 (1852), pp. 93-146; <a \
href=\"https://eudml.org/doc/147500\">alternative link</a>.", "Dorel \
Mihe\:0163, <a href=\"https://doi.org/10.1007/s12045-010-0123-4\">Legendre's \
and Kummer's theorems again</a>, Resonance, Vol. 15, No. 12 (2010), pp. \
1111-1121; <a \
href=\"https://www.ias.ac.in/public/Volumes/reso/015/12/1111-1121.pdf\">alter\
native link</a>.", "Armin Straub, Victor H. Moll and Tewodros Amdeberhan, <a \
href=\"https://eudml.org/doc/278348\">The p-adic valuation of k-central \
binomial coefficients</a>, Acta Arithmetica, Vol. 140, No. 1 (2009), pp. \
31-42.", "Wikipedia, <a \
href=\"https://en.wikipedia.org/wiki/Kummer&#39;s_theorem\">Kummer's \
theorem</a>."}, "Formulae" -> {"a(n) = Sum_{k>=0} floor(2*n/3^k) - \
2*Sum_{k>=0} floor(n/3^k). - _Benoit Cloitre_, Aug 26 2003", 
   "a(n) = A007949(A000984(n)). - _Reinhard Zumkeller_, Nov 19 2015", 
   "From _Robert Israel_, Oct 30 2016: (Start)", 
   "If 2*n < 3^k then a(3^k+n) = a(n).", 
   "If n < 3^k < 2*n then a(3^k+n) = a(n)+1.", 
   "If n < 3^k then a(2*3^k+n) = a(n)+1. (End)", 
   "a(n) = A053735(n) - A053735(2*n)/2. - _Amiram Eldar_, Feb 12 2021", 
   "From _Miles Wilson_, Jul 06 2025: (Start)", 
   "a(n) = A007949(n+1) + A067397(n).", 
   "G.f.: Sum_{k>=1} (x^(3^k/2+1/2)-x^(3^k))/((x-1)*(x^(3^k)-1)). (End)"}, 
 "Examples" -> {}, "CrossReferences" -> 
  {"Cf. A000984, A005836, A007949, A053735, A067397."}, 
 "Keywords" -> {"nonn", "easy"}, "Offset" -> {0, 6}, 
 "Author" -> "_N. J. A. Sloane_, _R. K. Guy_", "Extensions" -> {}, 
 "MathematicaCode" -> {"p=3; Array[ If[ Mod[ bi=Binomial[ 2#, # ], p ]==0, \
Select[ FactorInteger[ bi ], Function[ q, q[ [ 1 ] ]==p ], 1 ][ [ 1, 2 ] ], 0 \
]&, 27*3, 0 ]", "Table[ IntegerExponent[ Binomial[2 n, n], 3], {n, 0, 100}] \
(* _Jean-Fran\[CCedilla]ois Alcover_, Feb 15 2016 *)"}, 
 "MapleCode" -> {"f:= proc(n) option remember; local k,m,d;", 
   "k:= floor(log[3](n));", "d:= floor(n/3^k);", "m:= n-d*3^k;", 
   "if d = 2 or 2*m > 3^k then procname(m)+1", "else procname(m)", "fi", 
   "end proc:", "f(0):= 0:", 
   "map(f, [$0..100]); # _Robert Israel_, Oct 30 2016"}, 
 "OtherCode" -> <|"PARI" -> {"a(n) = valuation(binomial(2*n, n), 3)", "a(n)=m\
y(N=2*n,s);while(N\\=3,s+=N);while(n\\=3,s-=2*n);s \\\\ _Charles R Greathouse \
IV_, May 19 2013"}, "Haskell" -> 
    {"a000989 = a007949 . a000984  -- _Reinhard Zumkeller_, Nov 19 2015"}|>, 
 "FormerIDs" -> {"#57", "Jul", "15", "2025", "00:19:25"}, 
 "CrossReferenceIDs" -> {"A000984", "A005836", "A007949", "A053735", 
   "A067397"}|>
