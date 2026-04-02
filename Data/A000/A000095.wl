<|
 "ID" -> "A000095",
 "FormerIDs" -> {},
 "Revision" -> 39,
 "LastModified" -> "Jan 13 2026 13:58:52",
 "Sequence" -> {1, 2, 0, 0, 2, 0, 0, 0, 0, 4, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 2, 4, 0, 0, 2, 0, 0, 0, 0, 4, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 2, 0, 0, 0, 0, 4, 0, 0, 2, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 2, 4, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 4, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0},
 "Name" -> "Number of fixed points of Gamma_0 (n) of type i.",
 "Comments" -> {},
 "References" -> {"Bruno Schoeneberg, Elliptic Modular Functions, Springer-Verlag, NY, 1974, p. 101.", "Goro Shimura, Introduction to the Arithmetic Theory of Automorphic Functions, Princeton, 1971, see p. 25, Eq. (2)."},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000095/b000095.txt\">Table of n, a(n) for n = 1..10000</a>"},
 "Formulae" -> {"a(n) is multiplicative with a(2) = 2, a(2^e) = 0 if e>1, a(p^e) = 2 if p == 1 mod 4 and a(p^e) = 0 if p == 3 mod 4. - _Michael Somos_, Jul 15 2004", "Asymptotic mean: Limit_{m->oo} (1/m) * Sum_{k=1..m} a(k) = 2/Pi = 0.636619... (A060294). - _Amiram Eldar_, Oct 15 2022", "From _Ridouane Oudra_, Jan 10 2026: (Start)", "a(n) = A166486(n)*A091379(n).", "a(n) = Sum_{d|n} A086831(d)*A256452(n/d).", "a(n) = Sum_{d|n} A130779(d)*A350872(n/d).", "a(n) = 2*A000089(n) - A000089(2*n).", "a(2*n) = 2*A000089(2*n).", "a(2*n+1) = A000089(2*n+1).", "a(n) = 0 iff n is in A192450. (End)"},
 "Examples" -> {"G.f. = x + 2*x^2 + 2*x^5 + 4*x^10 + 2*x^13 + 2*x^17 + 2*x^25 + 4*x^26 + 2*x^29 + ..."},
 "CrossReferences" -> {"Cf. A027748, A060294, A124010, A000089, A166486, A091379, A086831, A256452, A130779, A350872, A192450."},
 "Keywords" -> {"nonn", "easy", "mult"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Values a(1)-a(10^4) double checked by _M. F. Hasler_, Mar 24 2012"},
 "MathematicaCode" -> {"A000095[ 1 ] = 1; A000095[ n_Integer ] := If[ Mod[ n, 4 ]==0, 0, Fold[ #1*(1+JacobiSymbol[ -1, #2 ])&, If[ EvenQ[ n ], 2, 1 ], Select[ First[ Transpose[ FactorInteger[ n ] ] ], OddQ ] ] ]", "a[ n_] := If[ n < 1, 0, Times @@ (Which[# == 1, 1, # == 2, 2 Boole[#2 == 1], Mod[#, 4] == 1, 2, True, 0] & @@@ FactorInteger[n])]; (* _Michael Somos_, Nov 15 2015 *)"},
 "MapleCode" -> {"A000095 := proc(n) local b,d: if irem(n,4) = 0 then RETURN(0); else b := 1; for d from 2 to n do if irem(n,d) = 0 and isprime(d) then b := b*(1+legendre(-1,d)); fi; od; RETURN(b); fi: end;"},
 "OtherCode" -> <|
 "PARI" -> {"{a(n) = my(t); if( n<=1 || n%4==0, n==1, t=1; fordiv(n, d, if( isprime(d), t *= (1 + kronecker(-1, d)))); t)}; /* _Michael Somos_, Jul 15 2004 */", "A000095(n)=n%3 && n%4 && n%7 && n%11 && return(prod(k=1,#n=factor(n)[,1],1+kronecker(-1,n[k]))) /* the n%4 is needed, the others only reduce execution time by 34% */ \\\\ _M. F. Hasler_, Mar 24 2012"},
 "Haskell" -> {"a000095 n = product $ zipWith f (a027748_row n) (a124010_row n) where\nf 2 e = if e == 1 then 2 else 0\nf p _ = if p `mod` 4 == 1 then 2 else 0\n-- _Reinhard Zumkeller_, Mar 24 2012"},
 "Python" -> {"from sympy import primefactors\ndef A000095(n): return 0 if n%4==0 or (f:=primefactors(n)) and any(p%4==3 for p in f) else 2**len(f) # _David Radcliffe_, Aug 20 2025"}
|>,
 "CrossReferenceIDs" -> {"A000089", "A027748", "A060294", "A086831", "A091379", "A124010", "A130779", "A166486", "A192450", "A256452", "A350872"},
 "FormattedWLCode" -> <|
 "DownValues" -> {HoldForm[A000095[1] = 1; A000095[n_Integer] := If[Mod[n, 4] == 0, 0, Fold[#1*(1 + JacobiSymbol[-1, #2]) & , If[EvenQ[n], 2, 1], Select[First[Transpose[FactorInteger[n]]], OddQ]]]], HoldForm[a[n_] := If[n < 1, 0, Times @@ (Which[#1 == 1, 1, #1 == 2, 2*Boole[#2 == 1], Mod[#1, 4] == 1, 2, True, 0] & ) @@@ FactorInteger[n]]]}
|>,
 "PureFunction" -> Function[n, If[n < 1, 0, Times @@ (Which[#1 == 1, 1, #1 == 2, 2*Boole[#2 == 1], Mod[#1, 4] == 1, 2, True, 0] & ) @@@ FactorInteger[n]]],
 "LLMComment" -> "Number of fixed points of Gamma_0(n) of type i; translated directly from the Mathematica code a[n_].",
 "SequenceClassification" -> "NumberTheoretic"
|>