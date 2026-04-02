<|
 "ID" -> "A000530",
 "FormerIDs" -> {},
 "Revision" -> 13,
 "LastModified" -> "Dec 03 2025 14:46:15",
 "Sequence" -> {1, 5, 28, 226, 2077, 20770, 222884, 2529541},
 "Name" -> "Let p(n, s, x) be predicate that number of occurrences of s's in x >= 2*n - the length of the longest sequence of s's in x. Then a(n)=#{x in {0,1}* | x ends in 0 and p(n,0,x) and (there is no prefix y of x such that p(n,0,y) or p(n,1,y))}.",
 "Comments" -> {"a(9) >= 29995812 (probably equal to this value)."},
 "References" -> {},
 "Links" -> {},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "hard", "more"},
 "Offset" -> {1, 2},
 "Author" -> "_Jonas Wallgren_",
 "Extensions" -> {"a(7)-a(8) from _Sean A. Irvine_, Nov 14 2010"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Counts binary words via translated Java recursion for A000530, using suffix version of the predicate.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, countA000530[n, 1, 1]]
|>