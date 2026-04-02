<|
 "ID" -> "A000468",
 "FormerIDs" -> {"M4870", "N2085"},
 "Revision" -> 32,
 "LastModified" -> "Jul 02 2025 16:01:53",
 "Sequence" -> {1, 12, 144, 1750, 23420, 303240, 3641100, 46113200, 575360400, 7346545000, 112402762000, 1351035564000, 16432451210000, 221411634520000, 2657142036440000, 34327724461500000, 434157115760200000, 5432127413542400000, 67405553164731000000, 1053071060221172000000},
 "Name" -> "Powers of ten written in base 8.",
 "Comments" -> {},
 "References" -> {"M. Abramowitz and I. A. Stegun, eds., Handbook of Mathematical Functions, National Bureau of Standards Applied Math. Series 55, 1964 (and various reprintings), p. 1017.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000468/b000468.txt\">Table of n, a(n) for n = 0..100</a>", "M. Abramowitz and I. A. Stegun, eds., <a href=\"http://www.convertit.com/Go/ConvertIt/Reference/AMS55.ASP\">Handbook of Mathematical Functions</a>, National Bureau of Standards, Applied Math. Series 55, Tenth Printing, 1972 [alternative scanned copy]."},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "base", "easy", "nice"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _James Sellers_, Jul 05 2000"},
 "MathematicaCode" -> {"FromDigits/@IntegerDigits[10^Range[0,20],8] (* _Harvey P. Dale_, Apr 08 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=fromdigits(digits(10^n,8)) \\\\ _Charles R Greathouse IV_, Feb 08 2017"},
 "Python" -> {"def a(n): return int(oct(10**n)[2:])\nprint([a(n) for n in range(20)]) # _Michael S. Branicky_, Jan 12 2021"}
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, FromDigits[IntegerDigits[10^n, 8]]],
 "LLMComment" -> "Powers of ten written in base 8: converts 10^n to its base-8 representation and reads those digits as a decimal integer.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 20
|>]
|>