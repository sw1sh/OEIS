<|
 "ID" -> "A000209",
 "FormerIDs" -> {},
 "Revision" -> 26,
 "LastModified" -> "Oct 28 2023 12:03:11",
 "Sequence" -> {0, 2, -2, 0, 1, -3, 0, 1, -7, 0, 1, -226, -1, 0, 7, -1, 0, 3, -1, 0, 2, -2, 0, 2, -2, 0, 1, -3, 0, 1, -6, 0, 1, -75, -1, 0, 8, -1, 0, 4, -1, 0, 2, -1, 0, 2, -2, 0, 1, -3, 0, 1, -6, 0, 1, -45, -1, 0, 8, -1, 0, 4, -1, 0, 2, -1, 0, 2, -2, 0, 1, -3, 0, 1, -6, 0, 1, -32, -1, 0, 9, -1},
 "Name" -> "Nearest integer to tan n.",
 "Comments" -> {"\"At lunch one day, feeling even more ebullient than usual, he [Richard Feynman] challenged the table to a competition. He bet that he could solve any problem within sixty seconds, to within ten percent accuracy, that could be stated within ten seconds. ... Under pressure, his friends found themselves unable to stump him. ... Then Paul Olum spoke up. ... He demanded the tangent of ten to the hundredth. The competition was over. ... Even Feynman could not produce that on short notice.\" [James Gleick, Genius, Pantheon, NY, 1992, p. 178.] - _N. J. A. Sloane_, Jun 25 2018"},
 "References" -> {},
 "Links" -> {"N. J. A. Sloane, <a href=\"/A000209/b000209.txt\">Table of n, a(n) for n = 0..20000</a> (first 1000 terms from T. D. Noe)"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"sign"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Round[Tan[Range[0,90]]] (* _Harvey P. Dale_, Aug 26 2013 *)"},
 "MapleCode" -> {"Digits := 100; f := n->round(evalf(tan(n))); [ seq(f(n), n=0..100) ];"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Round[Tan[n]]],
 "LLMComment" -> "Nearest integer to tan(n) where n is in radians; directly applies Round to Tan.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 82
|>]
|>