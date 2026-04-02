<|
 "ID" -> "A000280",
 "FormerIDs" -> {},
 "Revision" -> 25,
 "LastModified" -> "Jan 31 2017 01:28:00",
 "Sequence" -> {0, 1, 1, 2, 3, 11, 38, 1369, 56241, 2565782650, 177895665388171, 16891164530321501264425013171, 5629840598310484749297545401724540333537382},
 "Name" -> "a(n) = a(n-1) + a(n-2)^3.",
 "Comments" -> {"Next term has 85 digits. - _Harvey P. Dale_, Jun 20 2011"},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000280/b000280.txt\">Table of n, a(n) for n = 0..17</a>"},
 "Formulae" -> {"a(n) ~ c^(3^(n/2)), where c = 1.14457078346212152491547554986213352458144397286642473397... if n is even and c = 1.16698926092791545640507670257893418561351605568060984739... if n is odd. - _Vaclav Kotesovec_, Feb 26 2016"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000278."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 4},
 "Author" -> "Stephen J. Greenfield (greenfie(AT)math.rutgers.edu)",
 "Extensions" -> {"Mathematica program fixed by _Vaclav Kotesovec_, Feb 26 2016"},
 "MathematicaCode" -> {"RecurrenceTable[{a[0]==0,a[1]==1,a[n]==a[n-1]+a[n-2]^3},a,{n,15}] (* _Harvey P. Dale_, Jun 20 2011 *)"},
 "MapleCode" -> {"A000280 := proc(n) option remember; if n <= 1 then n else A000280(n-2)^3+A000280(n-1); fi; end;", "a[ -2]:=0: a[ -1]:=1:a[0]:=1: a[1]:=2: for n from 2 to 10 do a[n]:=a[n-1]+a[n-2]^3 od: seq(a[n], n=-2..10); # _Zerinvary Lajos_, Mar 19 2009"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000278"},
 "PureFunction" -> Function[n, Module[{a}, a[0] = 0; a[1] = 1; a[k_] := a[k] = a[k - 1] + a[k - 2]^3; a[n]]],
 "LLMComment" -> "Computes the recurrence a(n) = a(n-1) + a(n-2)^3 with a(0)=0, a(1)=1, using memoized recursion; no closed form exists.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 13
|>]
|>