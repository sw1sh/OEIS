<|
 "ID" -> "A000455",
 "FormerIDs" -> {"N0413"},
 "Revision" -> 40,
 "LastModified" -> "Mar 23 2025 03:57:15",
 "Sequence" -> {1, 2, 4, 8, 1, 6, 3, 2, 6, 4, 1, 2, 8, 2, 5, 6, 5, 1, 2, 1, 0, 2, 4, 2, 0, 4, 8, 4, 0, 9, 6, 8, 1, 9, 2, 1, 6, 3, 8, 4, 3, 2, 7, 6, 8, 6, 5, 5, 3, 6, 1, 3, 1, 0, 7, 2, 2, 6, 2, 1, 4, 4, 5, 2, 4, 2, 8, 8, 1, 0, 4, 8, 5, 7, 6, 2, 0, 9, 7, 1, 5, 2},
 "Name" -> "Digits of powers of 2.",
 "Comments" -> {"The number 0.a(0)a(1)a(2)...=0.124816... is a rich (or disjunctive) number. - _Robert FERREOL_, Apr 01 2020", "The constant whose decimal expansion is this sequence is irrational (Mahler, 1981). - _Amiram Eldar_, Mar 23 2025"},
 "References" -> {"David Gale, Tracking the Automatic ANT And Other Mathematical Explorations, 1998, pp. 42-43.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence)."},
 "Links" -> {"N. J. A. Sloane, <a href=\"/A000455/b000455.txt\">Table of n, a(n) for n = 0..9999</a>", "Archimedeans, <a href=\"https://archive.org/details/eureka-11/page/9/mode/2up\">The Problems Drive</a>, Eureka, Vol. 11 (1949), p. 10, problem (5) B.", "Kurt Mahler, <a href=\"https://doi.org/10.1016/0022-314X(81)90010-X\">On some irrational decimal fractions</a>, Journal of Number Theory, Vol. 13, No. 2 (1981), pp. 268-269."},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000079.", "Cf. A008564, A008565, A008566, A008567, A008568, A008569, A008570, A008571, A008572, A008573, A010054."},
 "Keywords" -> {"nonn", "base", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_; entry revised by _N. J. A. Sloane_, Jun 10 2012",
 "Extensions" -> {},
 "MathematicaCode" -> {"2^Range[0, 25] // IntegerDigits // Flatten (* _Jean-François Alcover_, Feb 08 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Scala" -> {"(List.fill(32)(2: BigInt)).scanLeft(1: BigInt)(_ * _).map(_.toString.toCharArray).flatten.map(_.toInt - 48) // _Alonso del Arte_, Mar 28 2020"}
|>,
 "CrossReferenceIDs" -> {"A000079", "A008564", "A008565", "A008566", "A008567", "A008568", "A008569", "A008570", "A008571", "A008572", "A008573", "A010054"},
 "PureFunction" -> Function[n, Flatten[IntegerDigits /@ (2^Range[0, n])][[n + 1]]],
 "LLMComment" -> "Returns the n-th digit in the concatenation of decimal digits of successive powers of 2 (2^0, 2^1, 2^2, ...), computed by flattening IntegerDigits of powers of 2 up to a sufficient range and indexing.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 82
|>]
|>