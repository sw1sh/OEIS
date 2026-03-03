<|"ID" -> "A000643", "Sequence" -> {0, 0, 1, 2, 4, 8, 24, 280, 16777496, 1942\
66889222572907091946190682351890664240683905213952125181240973890428520522527\
5672}, "Name" -> "a(n) = a(n-1) + 2^a(n-2).", 
 "Comments" -> {"The next term is too large to include.", 
   "The next term has 5050530 digits. - _Harvey P. Dale_, Jan 05 2024"}, 
 "References" -> {"D. E. Knuth, personal communication."}, "Links" -> {}, 
 "Formulae" -> {}, "Examples" -> {}, "CrossReferences" -> {"Cf. A000659."}, 
 "Keywords" -> {"nonn"}, "Offset" -> {0, 4}, "Author" -> "_N. J. A. Sloane_", 
 "Extensions" -> {"1 more term from _Vladeta Jovovic_, Mar 19 2000"}, 
 "MathematicaCode" -> {"Off[General::ovfl];a={1,0};Flatten[Prepend[Table[s=Pl\
us@@a;a=2^(RotateLeft[a]);a[[ -1]]=s,{n,8}],Table[0,{m,Length[a]-1}]]] (* \
_Vladimir Joseph Stephan Orlovsky_, Nov 18 2009 *)", "nxt[{a_,b_}]:={b,b+2^a}\
; NestList[nxt,{0,0},9][[;;,1]] (* _Harvey P. Dale_, Jan 05 2024 *)"}, 
 "MapleCode" -> {}, "OtherCode" -> <||>, 
 "FormerIDs" -> {"#21", "Jan", "05", "2024", "19:14:02"}, 
 "CrossReferenceIDs" -> {"A000659"}|>
