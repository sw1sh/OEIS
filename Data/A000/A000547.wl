<|
 "ID" -> "A000547",
 "FormerIDs" -> {},
 "Revision" -> 7,
 "LastModified" -> "Jun 20 2012 14:22:23",
 "Sequence" -> {0, 9, 18, 37, 25, 120, 36, 47, 42, 59, 137, 143, 51, 48, 141, 41, 57, 73, 77, 76, 166, 80, 104, 93, 78, 96, 181, 102, 91, 102, 209, 201, 197, 194, 196, 129, 230, 115, 200, 97, 213, 206, 115, 216, 220, 214, 208, 246, 211, 233, 199, 208, 209, 224, 207, 228},
 "Name" -> "Number of steps to reach 1 in sequence A000546.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000547/b000547.txt\">Table of n, a(n) for n = 1..100</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000546."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "Peter L. Stone [ PetStone(AT)aol.com ]",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000546"},
 "LLMComment" -> "Number of steps to reach 1 in sequence A000546; translated from the provided Java implementation using the Collatz step-count from A000546.",
 "SequenceClassification" -> "Recursive",
 "PureFunction" -> Function[n, If[n == 1, 0, Module[{v = 1, c = 0, d, k, collatz}, collatz[x_] := Module[{y = x, cnt = 0}, While[y != 1, y = If[EvenQ[y], Quotient[y, 2], 3*y + 1]; cnt++]; cnt]; While[True, d = v; For[k = 1, k < n, k++, v = v + 1; With[{t = collatz[v]}, If[c =!= t, c = t; d = v; Break[]]]]; If[d =!= v && collatz[v + 1] =!= c, Return[c]]]]]]
|>