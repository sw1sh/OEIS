<|
 "ID" -> "A000174",
 "FormerIDs" -> {},
 "Revision" -> 40,
 "LastModified" -> "Mar 25 2025 10:11:34",
 "Sequence" -> {1, 1, 1, 1, 2, 2, 1, 1, 2, 2, 2, 2, 2, 3, 2, 1, 3, 3, 3, 3, 4, 3, 3, 2, 2, 4, 4, 4, 4, 5, 3, 3, 4, 3, 5, 5, 5, 6, 5, 3, 5, 5, 5, 6, 5, 6, 5, 4, 4, 6, 7, 6, 8, 8, 7, 5, 6, 5, 8, 8, 4, 9, 7, 6, 7, 7, 8, 9, 9, 7, 9, 6, 7, 8, 10, 9, 9, 11, 7, 8, 8, 8, 11, 11, 9, 12, 11, 7, 9, 9, 12, 13, 9, 10, 11, 8, 6, 10, 13, 13, 13},
 "Name" -> "Number of partitions of n into 5 squares.",
 "Comments" -> {},
 "References" -> {"E. Grosswald, Representations of Integers as Sums of Squares. Springer-Verlag, NY, 1985, p. 84."},
 "Links" -> {"T. D. Noe, <a href=\"/A000174/b000174.txt\">Table of n, a(n) for n = 0..10000</a>", "<a href=\"/index/Su#ssq\">Index entries for sequences related to sums of squares</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Equivalent sequences for other numbers of squares: A010052 (1), A000161 (2), A000164 (3), A002635 (4), A000177 (6), A025422 (7), A025423 (8), A025424 (9), A025425 (10).", "Cf. A025429, A295160 (largest number k with a(k) = n)."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 5},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[PowersRepresentations[n, 5, 2] // Length, {n, 0, 100}] (* _Jean-François Alcover_, Feb 04 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000161", "A000164", "A000177", "A002635", "A010052", "A025422", "A025423", "A025424", "A025425", "A025429", "A295160"},
 "PureFunction" -> Function[n, Length[PowersRepresentations[n, 5, 2]]],
 "LLMComment" -> "Counts the number of ways to write n as a sum of 5 squares (unordered, with repetition allowed), using Mathematica's built-in PowersRepresentations.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 101
|>]
|>