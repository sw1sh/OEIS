<|
 "ID" -> "A000278",
 "FormerIDs" -> {},
 "Revision" -> 59,
 "LastModified" -> "Feb 26 2026 17:13:05",
 "Sequence" -> {0, 1, 1, 2, 3, 7, 16, 65, 321, 4546, 107587, 20773703, 11595736272, 431558332068481, 134461531248108526465, 186242594112190847520182173826, 18079903385772308300945867582153787570051, 34686303861638264961101080464895364211215702792496667048327},
 "Name" -> "a(n) = a(n-1) + a(n-2)^2 for n >= 2 with a(0) = 0 and a(1) = 1.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000278/b000278.txt\">Table of n, a(n) for n = 0..25</a>", "W. Duke, Stephen J. Greenfield, and Eugene R. Speer, <a href=\"https://cs.uwaterloo.ca/journals/JIS/green2/qf.html\">Properties of a Quadratic Fibonacci Recurrence</a>, J. Integer Seq. 1 (1998), Article #98.1.8."},
 "Formulae" -> {"a(2n) is asymptotic to A^(sqrt(2)^(2n-1)) where A=1.668751581493687393311628852632911281060730869124873165099170786836201970866312366402366761987... and a(2n+1) to B^(sqrt(2)^(2n)) where B=1.693060557587684004961387955790151505861127759176717820241560622552858106116817244440438308887... See reference for proof. - _Benoit Cloitre_, May 03 2003"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000283, A058182."},
 "Keywords" -> {"nonn", "changed"},
 "Offset" -> {0, 4},
 "Author" -> "Stephen J. Greenfield (greenfie(AT)math.rutgers.edu)",
 "Extensions" -> {"Name edited by _Petros Hadjicostas_, Nov 03 2019"},
 "MathematicaCode" -> {"Join[{a=0,b=1},Table[c=a^2+b;a=b;b=c,{n,16}]] (* _Vladimir Joseph Stephan Orlovsky_, Jan 22 2011 *)", "RecurrenceTable[{a[n +2] == a[n +1] + a[n]^2, a[0] == 1, a[1] == 1}, a, {n, 0, 16}] (* _Robert G. Wilson v_, Apr 14 2017 *)", "nxt[{a_,b_}]:={b,b+a^2}; NestList[nxt,{0,1},20][[;;,1]] (* _Harvey P. Dale_, Feb 26 2026 *)"},
 "MapleCode" -> {"A000278 := proc(n) option remember; if n <= 1 then n else A000278(n-2)^2+A000278(n-1); fi; end;"},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=if(n<2,n>0,a(n-1)+a(n-2)^2)"},
 "SageMath" -> {"def A000278():\nx, y = 0, 1\nwhile True:\nyield x\nx, y = x + y, x * x\na = A000278(); [next(a) for i in range(18)]  # _Peter Luschny_, Dec 17 2015"},
 "Magma" -> {"[n le 2 select n-1 else Self(n-1) + Self(n-2)^2: n in [1..18]]; // _Vincenzo Librandi_, Dec 17 2015"}
|>,
 "CrossReferenceIDs" -> {"A000283", "A058182"},
 "PureFunction" -> Function[n, Module[{a = {0, 1}}, Do[AppendTo[a, Last[a] + a[[-2]]^2], {n}]; a[[n + 1]]]],
 "LLMComment" -> "Computes a(n) = a(n-1) + a(n-2)^2 with a(0)=0, a(1)=1 using iterative recurrence; no closed form exists so the function builds the sequence up to index n.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 18
|>]
|>