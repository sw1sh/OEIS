<|
 "ID" -> "A000052",
 "FormerIDs" -> {},
 "Revision" -> 48,
 "LastModified" -> "Sep 22 2025 11:08:07",
 "Sequence" -> {8, 5, 4, 9, 1, 7, 6, 3, 2, 0, 18, 80, 88, 85, 84, 89, 81, 87, 86, 83, 82, 11, 15, 50, 58, 55, 54, 59, 51, 57, 56, 53, 52, 40, 48, 45, 44, 49, 41, 47, 46, 43, 42, 14, 19, 90, 98, 95, 94, 99, 91, 97, 96, 93, 92, 17, 70, 78, 75, 74, 79, 71, 77, 76, 73, 72},
 "Name" -> "1-digit numbers arranged in alphabetical order, then the 2-digit numbers arranged in alphabetical order, then the 3-digit numbers, etc.",
 "Comments" -> {"This sequence uses standard US English names for numbers. - _Daniel Forgues_, May 11 2016", "For example, standard US English writes out the number 101 as \"one hundred one\", whereas standard UK English writes it out as \"one hundred and one\" (see Links). - _Jon E. Schoenfield_, Dec 25 2016", "Alphabetical order is with spaces removed/disregarded, else, as a first example, a(1003)=8018 (\"eight thousand eighteen\") would follow a(1004)=8800 (\"eight thousand eight hundred\") among others. - _Michael S. Branicky_, Aug 05 2021"},
 "References" -> {},
 "Links" -> {"<a href=\"/A000052/b000052.txt\">Table of n, a(n) for n = 1..10000</a>", "Wiktionary, <a href=\"https://en.wiktionary.org/wiki/one_hundred_one\">one hundred one</a> (US)", "Wiktionary, <a href=\"https://en.wiktionary.org/wiki/one_hundred_and_one\">one hundred and one</a> (UK)"},
 "Formulae" -> {},
 "Examples" -> {"eight, five, four, nine, one, seven, six, three, two, zero, eighteen, etc.", "Examples of spelling convention used for values above 99:", "400: \"four hundred\"", "726: \"seven hundred twenty-six\"", "1992: \"one thousand nine hundred ninety-two\"", "2202: \"two thousand two hundred two\"", "101001: \"one hundred one thousand one\"", "726726: \"seven hundred twenty-six thousand seven hundred twenty-six\"", "101000001: \"one hundred one million one\""},
 "CrossReferences" -> {"Cf. A001058."},
 "Keywords" -> {"nonn", "base", "word"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Corrected by _Davin Park_, Dec 25 2016"},
 "MathematicaCode" -> {"Flatten@Join[{8, 5, 4, 9, 1, 7, 6, 3, 2, 0}, SortBy[Range[10^#, 10^(# + 1) - 1], StringReplace[IntegerName[#, \"Words\"], \",\" -> \"\"] &] & /@ Range[3]] (* _Davin Park_, Dec 25 2016 *)"},
 "MapleCode" -> {"V:= [[$0..9],[$10..99],[$100..999]]:", "seq(op(V[i][sort(map(convert,V[i],english,'And'),", "output=permutation)]),i=1..3); # _Robert Israel_, Jun 17 2016"},
 "OtherCode" -> <|
 "Python" -> {"from num2words import num2words\ndef n2w(n):\nreturn num2words(n).replace(\" and\", \"\").replace(\",\", \"\").replace(\" \", \"\")\ndef agen(maxdigits):\nfor d in range(1, maxdigits+1):\nyield from sorted(range(10**(d-1)-(d==1), 10**d), key=lambda x: n2w(x))\nprint([an for an in agen(2)]) # _Michael S. Branicky_, Aug 05 2021"}
|>,
 "CrossReferenceIDs" -> {"A001058"},
 "FormattedWLCode" -> <|
 "PureFunction" -> {HoldForm[Flatten[Join[{8, 5, 4, 9, 1, 7, 6, 3, 2, 0}, (SortBy[Range[10^#1, 10^(#1 + 1) - 1], StringReplace[IntegerName[#1, "Words"], "," -> ""] & ] & ) /@ Range[3]]]]}
|>,
 "PureFunction" -> Function[n, SortBy[Range[0, Max[n, 10]], StringDelete[IntegerName[#1, "Words"], {" ", "-", ","}] & ][[n]]],
 "LLMComment" -> "Returns the n-th integer when natural numbers are sorted alphabetically by their English names.",
 "SequenceClassification" -> "Other",
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 66,
 "Errors" -> {"a(8) expected 3 got 10", "a(9) expected 2 got 3", "a(10) expected 0 got 2", "a(11) expected 18 got 2", "a(12) expected 80 got 2", "a(13) expected 88 got 2", "a(14) expected 85 got 2", "a(15) expected 84 got 2", "a(16) expected 89 got 2", "a(17) expected 81 got 2"}
|>]
|>