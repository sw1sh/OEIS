<|
 "ID" -> "A000283",
 "FormerIDs" -> {},
 "Revision" -> 58,
 "LastModified" -> "Sep 16 2023 03:34:35",
 "Sequence" -> {0, 1, 1, 2, 5, 29, 866, 750797, 563696885165, 317754178345286893212434, 100967717855888389973004846476977145423449281581},
 "Name" -> "a(n) = a(n-1)^2 + a(n-2)^2 for n >= 2 with a(0) = 0 and a(1) = 1.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000283/b000283.txt\">Table of n, a(n) for n = 0..14</a>", "Steven J. Miller (ed.), <a href=\"https://www.jstor.org/stable/j.ctt1dr358t\">Benford's Law: Theory and Applications</a>, Princeton University Press, 2015; see page 5."},
 "Formulae" -> {"a(0)=0; for n >= 1, a(n) = floor(A^(2^(n-1))), where A=1.2353927377854368896\\ 22331013228440824347457186913679454733601897236639743839118542826528455451978134... - _Benoit Cloitre_, May 03 2003"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000278."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 4},
 "Author" -> "Stephen J. Greenfield (greenfie(AT)math.rutgers.edu)",
 "Extensions" -> {"Name clarified by _David A. Corneth_, Jul 14 2018"},
 "MathematicaCode" -> {"RecurrenceTable[{a[n + 2] == a[n + 1]^2 + a[n]^2, a[0] == 0, a[1] == 1}, a, {n, 0, 12}] (* _Emanuele Munarini_, Mar 30 2017 *)"},
 "MapleCode" -> {"A000283 := proc(n) option remember; if n <= 1 then n else A000283(n-2)^2+A000283(n-1)^2; fi; end;"},
 "OtherCode" -> <|
 "PARI" -> {"{a(n) = if( n<2, n>0, a(n-1)^2 + a(n-2)^2)}; /* _Michael Somos_, Feb 10 2002 */"},
 "Maxima" -> {"a(n) := if n=0 then 0 elseif n=1 then 1 else a(n-1)^2 + a(n-2)^2;\nmakelist(a(n),n,0,12); /* _Emanuele Munarini_, Mar 30 2017 */"}
|>,
 "CrossReferenceIDs" -> {"A000278"},
 "PureFunction" -> Function[n, Module[{seq = {0, 1}}, Do[AppendTo[seq, seq[[-1]]^2 + seq[[-2]]^2], {n}]; seq[[n + 1]]]],
 "LLMComment" -> "Recurrence a(n) = a(n-1)^2 + a(n-2)^2, a(0)=0, a(1)=1.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 11
|>]
|>