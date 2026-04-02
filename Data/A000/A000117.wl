<|
 "ID" -> "A000117",
 "FormerIDs" -> {"M1150", "N0438"},
 "Revision" -> 33,
 "LastModified" -> "Jun 26 2022 04:14:55",
 "Sequence" -> {1, 2, 4, 8, 18, 44, 122, 362, 1162, 3914, 13648, 48734, 176906, 649532, 2405236, 8964800, 33588234, 126390032, 477353376, 1808676326, 6872485104, 26179922024, 99957747388, 382443112538, 1466024067850, 5629516646996, 21651955485304, 83400061453514},
 "Name" -> "Number of even sequences with period 2n (bisection of A000011).",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000117/b000117.txt\">Table of n, a(n) for n = 0..500</a>", "E. N. Gilbert and J. Riordan, <a href=\"http://projecteuclid.org/euclid.ijm/1255631587\">Symmetry types of periodic sequences</a>, Illinois J. Math., 5 (1961), 657-665."},
 "Formulae" -> {"a(n) ~ 4^(n-1) / (2*n). - _Cedric Lorand_, Apr 18 2022"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000011."},
 "Keywords" -> {"nonn", "easy", "nice"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _David W. Wilson_, Jan 13 2000"},
 "MathematicaCode" -> {"b[0] = 1; b[n_] := (2^Floor[n/2] + (Table[EulerPhi[2d]*2^(n/d)/(2n), {d, Divisors[n]}] // Accumulate // Last))/2; a[n_] := b[2n]; Table[a[n], {n, 0, 30}] (* _Jean-François Alcover_, Mar 07 2014 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000011"},
 "PureFunction" -> Function[n, Module[{b}, b[0] = 1; b[m_] := (2^Floor[m/2] + Sum[EulerPhi[2*d]*(2^(m/d)/(2*m)), {d, Divisors[m]}])/2; b[2*n]]],
 "LLMComment" -> "Counts even necklaces with period 2n (bisection of A000011), computed via Burnside's lemma using Euler's totient function over divisors.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 28
|>]
|>