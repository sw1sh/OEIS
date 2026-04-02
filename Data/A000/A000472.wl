<|
 "ID" -> "A000472",
 "FormerIDs" -> {},
 "Revision" -> 28,
 "LastModified" -> "Sep 08 2022 08:44:28",
 "Sequence" -> {2, 5, 28, 802, 643726, 414383582242, 171713753231982206218246, 29485613049014079571725771288849499850026859242},
 "Name" -> "a(n) = a(n-1)^2 + (a(n-2) + 1)*(a(n-1) - a(n-2)^2).",
 "Comments" -> {},
 "References" -> {"Damiani, E.; D'Antona, O.; Naldi, G.; and Pavarino, L.; Tiling bricks with bricks. Stud. Appl. Math. 83 (1990), number 2, 91-110."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000472/b000472.txt\">Table of n, a(n) for n = 1..14</a>", "<a href=\"/index/Br#bricks\">Index entries for sequences related to bricks</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "nice", "easy"},
 "Offset" -> {1, 1},
 "Author" -> "Ottavio D'Antona [ dantona(AT)hermes.dsi.unimi.it ]",
 "Extensions" -> {},
 "MathematicaCode" -> {"RecurrenceTable[{a[1]==2,a[2]==5,a[n]==a[n-1]^2+(a[n-2]+1)(a[n-1]- a[n-2]^2)}, a[n],{n,10}] (* _Harvey P. Dale_, Sep 29 2011 *)"},
 "MapleCode" -> {"A000472 := proc(n) option remember; if n<=2 then 3*n-1 else A000472(n-1)^2+(1+A000472(n-2))*(A000472(n-1)-A000472(n-2)^2); fi; end;"},
 "OtherCode" -> <|
 "Magma" -> {"I:=[2,5]; [n le 2 select I[n] else  Self(n-1)^2 + (Self(n-2)+1)*(Self(n-1)-Self(n-2)^2 ): n in [1..10]]; // _Vincenzo Librandi_, Sep 30 2011"},
 "Haskell" -> {"a000472 n = a000472_list !! (n-1)\na000472_list = 2 : 5 : zipWith (+) (map (^ 2) $ tail a000472_list)\n(zipWith (*) (map (+ 1) a000472_list)\n(zipWith (-) (tail a000472_list)\n(map (^ 2) a000472_list)))\n-- _Reinhard Zumkeller_, Oct 03 2012"}
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Module[{a}, a[1] = 2; a[2] = 5; a[k_] := a[k] = a[k - 1]^2 + (a[k - 2] + 1)*(a[k - 1] - a[k - 2]^2); a[n]]],
 "LLMComment" -> "Sequence defined by the recurrence a(n) = a(n-1)^2 + (a(n-2)+1)*(a(n-1) - a(n-2)^2) with a(1)=2, a(2)=5; computed via memoized recursion.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 8
|>]
|>