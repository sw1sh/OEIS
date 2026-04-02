<|
 "ID" -> "A000336",
 "FormerIDs" -> {},
 "Revision" -> 30,
 "LastModified" -> "Jan 21 2019 13:02:08",
 "Sequence" -> {1, 2, 3, 4, 24, 576, 165888, 9172942848, 21035720123168587776, 18437563379178327736384102280592359424, 590180110002114158896983994712576414865667267958188575935810179040280576},
 "Name" -> "a(n) = a(n-1)*a(n-2)*a(n-3)*a(n-4); for n < 5, a(n) = n.",
 "Comments" -> {"The next term has 139 digits. - _Harvey P. Dale_, Jan 21 2019"},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000336/b000336.txt\">Table of n, a(n) for n = 1..15</a>", "B. K. Agarwala and F. C. Auluck, <a href=\"/A000093/a000093.pdf\">Statistical mechanics and partitions into non-integral powers of integers</a>, Proc. Camb. Phil. Soc., 47 (1951), 207-216. [Annotated scanned copy]"},
 "Formulae" -> {"a(n) = 2^A251656(n) * 3^A001631(n-1). - _Vaclav Kotesovec_, Feb 02 2016", "a(n) = a(n-1)^2 / a(n-5), for n > 5. - _M. F. Hasler_, Apr 22 2018"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000301, A000308, A001631, A003586, A251656."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"t = {1, 2, 3, 4}; Do[AppendTo[t, t[[-1]]*t[[-2]]*t[[-3]]*t[[-4]]], {n, 5, 15}] (* _T. D. Noe_, Jun 19 2012 *)", "nxt[{a_,b_,c_,d_}]:={b,c,d,a b c d}; NestList[nxt,{1,2,3,4},10][[All,1]] (* _Harvey P. Dale_, Jan 21 2019 *)"},
 "MapleCode" -> {"A000336 := proc(n) option remember; if n <=4 then n else A000336(n-1)*A000336(n-2)*A000336(n-3)*A000336(n-4); fi; end;"},
 "OtherCode" -> <|
 "PARI" -> {"a(n,a=[24,1,2,3,4])={for(n=6,n,a[n%5+1]=a[(n-1)%5+1]^2\\a[n%5+1]);a[n%5+1]} \\\\ _M. F. Hasler_, Apr 22 2018", "first(n) = n = max(n, 5); my(res = vector(n)); for(i=1, 4, res[i] = i); res[5]=24; for(i = 6, n, res[i] = res[i-1]^2 / res[i - 5]); res \\\\ _David A. Corneth_, Apr 22 2018"}
|>,
 "CrossReferenceIDs" -> {"A000301", "A000308", "A001631", "A003586", "A251656"},
 "PureFunction" -> Function[n, Module[{t = {1, 2, 3, 4}}, Do[AppendTo[t, t[[-1]]*t[[-2]]*t[[-3]]*t[[-4]]], {n - 4}]; t[[n]]]],
 "LLMComment" -> "Computes a(n) where a(n) = a(n-1)*a(n-2)*a(n-3)*a(n-4) with a(1)=1,a(2)=2,a(3)=3,a(4)=4, using iterative list building.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 11
|>]
|>