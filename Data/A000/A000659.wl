<|"ID" -> "A000659", "Sequence" -> {0, 0, 1, 2, 5, 34, 17179869189}, 
 "Name" -> "a(n) = 2^a(n-1) + a(n-2).", 
 "Comments" -> {"The next term has 5171655948 digits. - _Franklin T. \
Adams-Watters_, Jul 03 2009"}, "References" -> {}, "Links" -> {}, 
 "Formulae" -> {}, "Examples" -> {}, "CrossReferences" -> {"Cf. A000643."}, 
 "Keywords" -> {"nonn"}, "Offset" -> {0, 4}, "Author" -> "_N. J. A. Sloane_", 
 "Extensions" -> {}, "MathematicaCode" -> {"Join[{a=0,b=0},Table[c=2^b+a;a=b;\
b=c,{n,5}]] (* _Vladimir Joseph Stephan Orlovsky_, Apr 13 2011 *)", "nxt[{a_,\
b_}]:={b,2^b+a}; NestList[nxt,{0,0},6][[All,1]] (* _Harvey P. Dale_, Apr 09 \
2022 *)"}, "MapleCode" -> {}, "OtherCode" -> <||>, 
 "FormerIDs" -> {"#16", "Apr", "09", "2022", "11:36:51"}, 
 "CrossReferenceIDs" -> {"A000643"}|>
