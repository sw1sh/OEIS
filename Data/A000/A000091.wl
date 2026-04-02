<|
 "ID" -> "A000091",
 "FormerIDs" -> {},
 "Revision" -> 21,
 "LastModified" -> "Sep 18 2018 02:14:44",
 "Sequence" -> {1, 2, 2, 2, 0, 4, 2, 2, 0, 0, 0, 4, 2, 4, 0, 2, 0, 0, 2, 0, 4, 0, 0, 4, 0, 4, 0, 4, 0, 0, 2, 2, 0, 0, 0, 0, 2, 4, 4, 0, 0, 8, 2, 0, 0, 0, 0, 4, 2, 0, 0, 4, 0, 0, 0, 4, 4, 0, 0, 0, 2, 4, 0, 2, 0, 0, 2, 0, 0, 0, 0, 0, 2, 4, 0, 4, 0, 8, 2, 0, 0, 0, 0, 8, 0, 4, 0, 0, 0, 0, 4, 0, 4, 0, 0, 4, 2, 4, 0, 0, 0, 0, 2, 4, 0},
 "Name" -> "Multiplicative with a(2^e) = 2 for k >= 1; a(3) = 2, a(3^e) = 0 for k >= 2; a(p^e) = 0 if p > 3 and p == -1 (mod 3); a(p^e) = 2 if p > 3 and p == 1 (mod 3).",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Christian G. Bower, <a href=\"/A000091/b000091.txt\">Table of n, a(n) for n = 1..2000</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "easy", "mult"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Description corrected Mar 02 2004. (The old description defined A000086, not this sequence.)"},
 "MathematicaCode" -> {"a[1] = 1; a[n_] := Block[{b, d, nt, c = 1}, If[Mod[n, 2] == 0, c = c*2]; If[Mod[n, 3] == 0, c = c*2]; nt = n; While[ Mod[nt, 2] == 0, nt = nt/2]; While[ Mod[nt, 3] == 0, nt = nt/3]; If[Mod[n, 9] == 0, Return[0]]; b = 1; For[d = 3, d <= nt, d++, If[Mod[nt, d] == 0 && PrimeQ[d], b = b*(1+JacobiSymbol[-3, d])]]; Return[b*c]]; Table[a[n], {n, 1, 105}] (* _Jean-François Alcover_, Feb 06 2012, after Maple *)"},
 "MapleCode" -> {"A000091 := proc(n) local b,d,nt,c; if n = 1 then RETURN(1); fi; c := 1; if n mod 2 = 0 then c := c*2; fi; if n mod 3 = 0 then c := c*2; fi; nt := n; while nt mod 2 = 0 do nt := nt/2; od; while nt mod 3 = 0 do nt := nt/3; od; if irem(n,9) = 0 then RETURN(0); fi; b := 1; for d from 3 to nt do if irem(nt,d) = 0 and isprime(d) then b := b*(1+legendre(-3,d)); fi; od; RETURN(b*c); end;"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "FormattedWLCode" -> <|
 "Table" -> {HoldForm[a[1] = 1; a[n_] := Block[{b, d, nt, c = 1}, If[Mod[n, 2] == 0, c = c*2]; If[Mod[n, 3] == 0, c = c*2]; nt = n; While[Mod[nt, 2] == 0, nt = nt/2]; While[Mod[nt, 3] == 0, nt = nt/3]; If[Mod[n, 9] == 0, Return[0]]; b = 1; For[d = 3, d <= nt, d++, If[Mod[nt, d] == 0 && PrimeQ[d], b = b*(1 + JacobiSymbol[-3, d])]]; Return[b*c]]; Table[a[n], {n, 1, 105}]]}
|>,
 "PureFunction" -> Function[n, If[n == 1, 1, Block[{b, d, nt, c = 1}, If[Mod[n, 2] == 0, c = c*2]; If[Mod[n, 3] == 0, c = c*2]; nt = n; While[Mod[nt, 2] == 0, nt = nt/2]; While[Mod[nt, 3] == 0, nt = nt/3]; If[Mod[n, 9] == 0, Return[0]]; b = 1; For[d = 3, d <= nt, d++, If[Mod[nt, d] == 0 && PrimeQ[d], b = b*(1 + JacobiSymbol[-3, d])]]; b*c]]],
 "LLMComment" -> "Multiplicative sequence determined by prime powers modulo 3; directly translated from the provided Mathematica code a[n_].",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 105,
 "Errors" -> {"a(9) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}", "a(18) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}", "a(27) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}", "a(36) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}", "a(45) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}", "a(54) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}", "a(63) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}", "a(72) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}", "a(81) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}", "a(90) expected 0 got {'__type': 'Return', 'value': 'Return[0]'}"}
|>]
|>