<|
 "ID" -> "A000448",
 "Sequence" -> {0, 25, 325, 1105, 4225, 5525, 27625, 27625, 71825, 138125, 160225, 160225, 801125, 801125, 801125, 801125, 2082925, 2082925, 4005625, 4005625, 5928325, 5928325, 5928325, 5928325, 29641625, 29641625, 29641625, 29641625, 29641625, 29641625, 29641625, 29641625},
 "Name" -> "Smallest number that is the sum of 2 squares in at least n ways.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Ray Chandler, <a href=\"/A000448/b000448.txt\">Table of n, a(n) for n = 1..10000</a>", "<a href=\"/index/Su#ssq\">Index entries for sequences related to sums of squares</a>"},
 "Formulae" -> {"a(n) = min { A000446(k) ; k >= n }. - _M. F. Hasler_, Jul 06 2024"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000446 (smallest number that is the sum of 2 squares in exactly n ways)."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Extended by _Ray Chandler_, Jan 13 2012"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "FormerIDs" -> {"#16", "Jul", "06", "2024", "13:18:55"},
 "CrossReferenceIDs" -> {"A000446"},
 "LLMComment" -> "Gives the smallest number expressible as a sum of two squares in at least n ways; no simple closed form exists, requires search over integers counting representations as sums of two squares.",
 "SequenceClassification" -> "NumberTheoretic"
|>