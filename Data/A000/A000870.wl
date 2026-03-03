<|"ID" -> "A000870", "Sequence" -> {6, 7, 16, 17, 60, 61, 62, 63, 64, 65, 66, 
   67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 600, 601, 602, 603, 
   604, 605, 606, 607, 608, 609, 610, 611, 612, 613, 614, 615, 616, 617, 618, 
   619, 620}, "Name" -> "Numbers beginning with letter 's' in English.", 
 "Comments" -> {}, "References" -> {}, 
 "Links" -> {"John Cerkan, <a href=\"/A000870/b000870.txt\">Table of n, a(n) \
for n = 1..10000</a>"}, "Formulae" -> {}, "Examples" -> {}, 
 "CrossReferences" -> {"Subsequence of A125299.", 
   "Cf. A000865, A000867, A000873, A000981, A006092."}, 
 "Keywords" -> {"word", "nonn"}, "Offset" -> {1, 1}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> 
  {"Edited by _John Cerkan_, Feb 13 2017"}, 
 "MathematicaCode" -> {"Select[Range[10^3], Function[d, \
Or[And[Mod[IntegerLength@ #, 3] == 2, MemberQ[{16, 17}, FromDigits@ Take[d, \
2]]], MemberQ[{6, 7}, First@ d]]]@ IntegerDigits@ # &] (* _Michael De \
Vlieger_, Feb 13 2017 *)"}, "MapleCode" -> {}, "OtherCode" -> <||>, 
 "FormerIDs" -> {"#13", "Apr", "01", "2017", "00:33:28"}, 
 "CrossReferenceIDs" -> {"A000865", "A000867", "A000873", "A000981", 
   "A006092", "A125299"}|>
