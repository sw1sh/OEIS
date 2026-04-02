<|
 "ID" -> "A000643",
 "FormerIDs" -> {},
 "Revision" -> 21,
 "LastModified" -> "Jan 05 2024 19:14:02",
 "Sequence" -> {0, 0, 1, 2, 4, 8, 24, 280, 16777496, 1942668892225729070919461906823518906642406839052139521251812409738904285205225275672},
 "Name" -> "a(n) = a(n-1) + 2^a(n-2).",
 "Comments" -> {"The next term is too large to include.", "The next term has 5050530 digits. - _Harvey P. Dale_, Jan 05 2024"},
 "References" -> {"D. E. Knuth, personal communication."},
 "Links" -> {},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000659."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 4},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"1 more term from _Vladeta Jovovic_, Mar 19 2000"},
 "MathematicaCode" -> {"Off[General::ovfl];a={1,0};Flatten[Prepend[Table[s=Plus@@a;a=2^(RotateLeft[a]);a[[ -1]]=s,{n,8}],Table[0,{m,Length[a]-1}]]] (* _Vladimir Joseph Stephan Orlovsky_, Nov 18 2009 *)", "nxt[{a_,b_}]:={b,b+2^a}; NestList[nxt,{0,0},9][[;;,1]] (* _Harvey P. Dale_, Jan 05 2024 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000659"},
 "PureFunction" -> Function[n, Module[{a = {0, 0}}, Do[a = {Last[a], Last[a] + 2^First[a]}, {n}]; First[a]]],
 "LLMComment" -> "Computes the recurrence a(n) = a(n-1) + 2^a(n-2) with a(0)=a(1)=0 by iterating the state pair {a(k), a(k+1)} n times.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 10
|>]
|>