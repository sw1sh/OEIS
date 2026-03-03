<|"ID" -> "A000981", "Sequence" -> {9, 19, 90, 91, 92, 93, 94, 95, 96, 97, 
   98, 99, 900, 901, 902, 903, 904, 905, 906, 907, 908, 909, 910, 911, 912, 
   913, 914, 915, 916, 917, 918, 919, 920, 921, 922, 923, 924, 925, 926, 927, 
   928, 929, 930}, "Name" -> "Numbers beginning with letter 'n' in English.", 
 "Comments" -> {}, "References" -> {}, 
 "Links" -> {"John Cerkan, <a href=\"/A000981/b000981.txt\">Table of n, a(n) \
for n = 1..10000</a>"}, "Formulae" -> {}, "Examples" -> {}, 
 "CrossReferences" -> {"Subsequence of A125299.", 
   "Cf. A000865, A000867, A000870, A000873, A006092."}, 
 "Keywords" -> {"word", "nonn"}, "Offset" -> {1, 1}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> 
  {"Edited by _John Cerkan_, Feb 13 2017"}, 
 "MathematicaCode" -> {"Select[Range[10^3], Function[d, \
Or[And[Mod[IntegerLength@ #, 3] == 2, FromDigits@ Take[d, 2] == 19], First@ d \
== 9]]@ IntegerDigits@ # &] (* _Michael De Vlieger_, Feb 13 2017 *)"}, 
 "MapleCode" -> {}, "OtherCode" -> <||>, 
 "FormerIDs" -> {"#12", "Apr", "01", "2017", "00:45:59"}, 
 "CrossReferenceIDs" -> {"A000865", "A000867", "A000870", "A000873", 
   "A006092", "A125299"}|>
