<|"ID" -> "A000873", "Sequence" -> {8, 11, 18, 80, 81, 82, 83, 84, 85, 86, 
   87, 88, 89, 800, 801, 802, 803, 804, 805, 806, 807, 808, 809, 810, 811, 
   812, 813, 814, 815, 816, 817, 818, 819, 820, 821, 822, 823, 824, 825, 826, 
   827, 828, 829}, "Name" -> "Numbers beginning with letter 'e' in English.", 
 "Comments" -> {}, "References" -> {}, 
 "Links" -> {"John Cerkan, <a href=\"/A000873/b000873.txt\">Table of n, a(n) \
for n = 1..10000</a>"}, "Formulae" -> {}, "Examples" -> {}, 
 "CrossReferences" -> {"Subsequence of A000852.", 
   "Cf. A000865, A000867, A000870, A000981, A006092."}, 
 "Keywords" -> {"word", "nonn"}, "Offset" -> {1, 1}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> 
  {"Corrected by Sam Alexander (pink2001x(AT)hotmail.com)", 
   "Edited by _John Cerkan_, Feb 13 2017"}, 
 "MathematicaCode" -> {"Select[Range[10^3], Function[d, \
Or[And[Mod[IntegerLength@ #, 3] == 2, MemberQ[{11, 18}, FromDigits@ Take[d, \
2]]], First@ d == 8]]@ IntegerDigits@ # &] (* _Michael De Vlieger_, Feb 13 \
2017 *)"}, "MapleCode" -> {}, "OtherCode" -> <||>, 
 "FormerIDs" -> {"#19", "Apr", "01", "2017", "00:34:16"}, 
 "CrossReferenceIDs" -> {"A000852", "A000865", "A000867", "A000870", 
   "A000981", "A006092"}|>
