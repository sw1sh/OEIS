<|
 "ID" -> "A000308",
 "FormerIDs" -> {},
 "Revision" -> 19,
 "LastModified" -> "Feb 01 2022 00:52:27",
 "Sequence" -> {1, 2, 3, 6, 36, 648, 139968, 3265173504, 296148833645101056, 135345882205792807436868315512832, 130876399105969522361889021452224949874232743897657526714368},
 "Name" -> "a(n) = a(n-1)*a(n-2)*a(n-3) with a(1)=1, a(2)=2 and a(3)=3.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"John Cerkan, <a href=\"/A000308/b000308.txt\">Table of n, a(n) for n = 1..15</a>"},
 "Formulae" -> {"a(n) = 2^A001590(n-1)*3^A000073(n-1). - _Henry Bottomley_, Jul 16 2001"},
 "Examples" -> {"a(6)=36*6*3=648."},
 "CrossReferences" -> {"Cf. A000304, A000336, A063401."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {"A000308 := proc(n) option remember; if n <=3 then n else A000308(n-1)*A000308(n-2)*A000308(n-3); fi; end;"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000304", "A000336", "A063401"},
 "PureFunction" -> Function[n, Module[{a = {1, 2, 3}}, Do[AppendTo[a, a[[-1]]*a[[-2]]*a[[-3]]], {n - 3}]; a[[n]]]],
 "LLMComment" -> "Computes the tribonacci-like product recurrence a(n)=a(n-1)*a(n-2)*a(n-3) with seeds 1,2,3 using iterative accumulation of the sequence.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 11
|>]
|>