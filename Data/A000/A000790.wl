<|
 "ID" -> "A000790",
 "Sequence" -> {4, 4, 341, 6, 4, 4, 6, 6, 4, 4, 6, 10, 4, 4, 14, 6, 4, 4, 6, 6, 4, 4, 6, 22, 4, 4, 9, 6, 4, 4, 6, 6, 4, 4, 6, 9, 4, 4, 38, 6, 4, 4, 6, 6, 4, 4, 6, 46, 4, 4, 10, 6, 4, 4, 6, 6, 4, 4, 6, 15, 4, 4, 9, 6, 4, 4, 6, 6, 4, 4, 6, 9, 4, 4, 15, 6, 4, 4, 6, 6, 4, 4, 6, 21, 4, 4, 10, 6, 4},
 "Name" -> "Primary pretenders: least composite c such that n^c == n (mod c).",
 "Comments" -> {"It is remarkable that this sequence is periodic with period 19568584333460072587245340037736278982017213829337604336734362\\ 294738647777395483196097971852999259921329236506842360439300 = 2^2 * 3^2 * 5^2 * 7^2 * 11^2 * 13^2 * 17^2 * 19^2 * 23^2 * 29 * 31 * 37 * 41 * 43 * 47 * 53 * 59 * 61 * 67 * 71 * 73 * 79 * 83 * 89 * 97 * 101 * 103 * 107 * 109 * 113 * 127 * 131 * 137 * 139 * 149 * 151 * 157 * 163 * 167 * 173 * 179 * 181 * 191 * 193 * 197 * 199 * 211 * 223 * 227 * 229 * 233 * 239 * 241 * 251 * 257 * 263 * 269 * 271 * 277.", "Note that the period is 277# * 23# (where as usual # is the primorial). - _Charles R Greathouse IV_, Feb 23 2014", "Records are 4, 341, 382 & 561, and they occur at indices of 0, 2, 383 & 10103. - _Robert G. Wilson v_, Feb 22 2014", "Andrzej Schinzel (1961) proved that a(n) > 6 if and only if n == {2, 11} (mod 12). - _Thomas Ordowski_ and _Krzysztof Ziemak_, Jan 21 2018", "We have a(n) <= A090086(n), with equality iff gcd(a(n),n) = 1. - _Thomas Ordowski_, Feb 13 2018", "Sequence b(n) = gcd(a(n), n) is also periodic with period P = 23# * 277#, because this is the LCM of all terms, cf. A108574. - _M. F. Hasler_, Feb 16 2018"},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000790/b000790.txt\">Table of n, a(n) for n = 0..10000</a>", "John H. Conway, Richard K. Guy, W. A. Schneeberger and N. J. A. Sloane, <a href=\"http://neilsloane.com/doc/primary.html\">The Primary Pretenders</a>, Acta Arith. 78 (1997), 307-313.", "Steven Finch, <a href=\"https://doi.org/10.1007/s00283-021-10060-2\">The On-Line Encyclopedia of Integer Sequences, founded in 1964 by N. J. A. Sloane</a>, A Tribute to John Horton Conway, The Mathematical Intelligencer (2021) Vol. 43, 146-147.", "A. Rotkiewicz, <a href=\"http://matwbn.icm.edu.pl/ksiazki/aa/aa91/aa9114.pdf\">Periodic sequences of pseudoprimes connected with Carmichael numbers and the least period of the function lx^C</a>, Acta Arith. XCI.1 (1999), 75-83.", "A. Schinzel, <a href=\"https://doi.org/10.1007/BF0285438\">Sur les nombres composés n qui divisent a^n - a</a>, Rend. Circ. Mat. Palermo (2) 7 (1958), 37-41.", "W. Sierpiński, <a href=\"https://doi.org/10.14708/wm.v4i2.2458\">A remark on composite numbers m which are factors of a^m - a</a>, Wiadom. Mat. 4 (1961), 183-184 (in Polish; MR 23#A87).", "<a href=\"/index/Per#periodic\">OEIS Index to periodic sequences.</a>"},
 "Formulae" -> {},
 "Examples" -> {"a(2) = 341 because 2^341 == 2 (mod 341) and there is no smaller composite number c such that 2^c == 2 (mod c).", "a(3) = 6 because 3^6 == 3 (mod 6) (whereas 3^4 == 1 (mod 4))."},
 "CrossReferences" -> {"Cf. A108574 (all values occurring in this sequence).", "Cf. A002808, A090086, A295997 (it has the same set of distinct terms)."},
 "Keywords" -> {"nonn", "nice"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"a[n_] := For[c = 4, True, c = If[PrimeQ[c + 1], c + 2, c + 1], If[PowerMod[n, c, c] == Mod[n, c], Return[c]]]; Table[a[n], {n, 0, 100}] (* _Jean-François Alcover_, Oct 18 2013 *)"},
 "MapleCode" -> {"f:= proc(n) local c;", "for c from 4 do", "if not isprime(c) and n &^ c - n mod c = 0 then return c fi", "od", "end proc:", "map(f, [$0..100]); # _Robert Israel_, Jan 21 2018"},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=forcomposite(c=4,554,if(Mod(n,c)^c==n,return(c))); 561 \\\\ _Charles R Greathouse IV_, Feb 23 2014"},
 "Haskell" -> {"import Math.NumberTheory.Moduli (powerMod)\na000790 n = head [c | c <- a002808_list, powerMod n c c == mod n c]\n-- _Reinhard Zumkeller_, Jul 11 2014"},
 "Python" -> {"from sympy import isprime\ndef A000790(n):\nc = 4\nwhile pow(n,c,c) != (n % c) or isprime(c):\nc += 1\nreturn c # _Chai Wah Wu_, Apr 02 2021"}
|>,
 "FormerIDs" -> {"#83", "Dec", "30", "2023", "03:10:19"},
 "CrossReferenceIDs" -> {"A002808", "A090086", "A108574", "A295997"},
 "PureFunction" -> Function[n, For[c = 4, True, c = If[PrimeQ[c + 1], c + 2, c + 1], If[PowerMod[n, c, c] == Mod[n, c], Return[c]]]],
 "LLMComment" -> "Finds the least composite c such that n^c == n (mod c), iterating over composites starting at 4 by skipping primes.",
 "SequenceClassification" -> "NumberTheoretic"
|>