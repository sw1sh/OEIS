<|
 "ID" -> "A000398",
 "Sequence" -> {0, 1, 2, 3, 4, 5, 6, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64},
 "Name" -> "Numbers of form x^2 + 2y^2 + 2yz + 4z^2.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000398/b000398.txt\">Table of n, a(n) for n = 1..1000</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Complement of A097634."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {1, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"q=16;imax=q^2;Select[Union[Flatten[Table[x^2+2*y^2+2*y*z+4*z^2,{z,-q,q},{y,0,q},{x,0,q}]]],#<=imax&] (* _Vladimir Joseph Stephan Orlovsky_, Apr 19 2011 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "FormerIDs" -> {"#21", "Jul", "08", "2017", "01:23:21"},
 "CrossReferenceIDs" -> {"A097634"},
 "LLMComment" -> "Numbers representable as x^2 + 2y^2 + 2yz + 4z^2 for integers x,y,z; no simple closed form exists, computed by brute-force search over integer triples.",
 "SequenceClassification" -> "NumberTheoretic"
|>