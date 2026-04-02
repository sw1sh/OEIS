<|
 "ID" -> "A000662",
 "FormerIDs" -> {"M2180", "N0872"},
 "Revision" -> 42,
 "LastModified" -> "Jul 02 2024 15:02:08",
 "Sequence" -> {2, 136, 22377984, 768614354122719232, 354460798875983863749270670915141632, 146267071761884981524915186989628577728537526896649216991428608},
 "Name" -> "Number of relations with 3 arguments on n nodes.",
 "Comments" -> {},
 "References" -> {"F. Bergeron, G. Labelle and P. Leroux, Combinatorial Species and Tree-Like Structures, Cambridge, 1998, p. 76 (2.2.31)", "W. Oberschelp, Kombinatorische Anzahlbestimmungen in Relationen, Math. Ann., 174 (1967), 53-78.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000662/b000662.txt\">Table of n, a(n) for n = 1..15</a>", "P. J. Cameron, <a href=\"https://cs.uwaterloo.ca/journals/JIS/VOL3/groups.html\">Sequences realized by oligomorphic permutation groups</a>, J. Integ. Seqs. Vol. 3 (2000), #00.1.5.", "W. Oberschelp, <a href=\"/A000662/a000662.pdf\">Strukturzahlen in endlichen Relationssystemen</a>, in Contributions to Mathematical Logic (Proceedings 1966 Hanover Colloquium), pp. 199-213, North-Holland Publ., Amsterdam, 1968. [Annotated scanned copy]"},
 "Formulae" -> {"a(n) = Sum_{1*s_1+2*s_2+...=n} (fixA[s_1, s_2,...]/(1^s_1*s_1!*2^s_2*s_2!*...)) where fixA[s_1, s_2, ...] = 2^Sum_{i, j, k>=1} (i*j*k*s_i*s_j*s_k/lcm(i, j, k)). - _Christian G. Bower_, Jan 06 2004"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000595, A001377, A051241."},
 "Keywords" -> {"nonn", "nice"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Python" -> {"from itertools import product\nfrom math import factorial, prod, lcm\nfrom fractions import Fraction\nfrom sympy.utilities.iterables import partitions\ndef A000662(n): return int(sum(Fraction(1<<sum(r*s*t//lcm(r,s,t)*p[r]*p[s]*p[t] for r,s,t in product(p.keys(),repeat=3)),prod(q**p[q]*factorial(p[q]) for q in p)) for p in partitions(n))) # _Chai Wah Wu_, Jul 02 2024"}
|>,
 "CrossReferenceIDs" -> {"A000595", "A001377", "A051241"},
 "LLMComment" -> "Counts the number of 3-argument relations on n nodes (functions from n^3 to {0,1} up to permutation of nodes); computed via Burnside/Polya enumeration with a complex cycle index sum over partitions, no simple closed form available.",
 "SequenceClassification" -> "Combinatorial"
|>