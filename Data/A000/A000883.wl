<|"ID" -> "A000883", "Sequence" -> {2, 9, 443, 11211435, 24019199779842731, 
   221537999297485986455406144733751979, 
   37692737381938865697777013349182261812327566685142592258699083037385861803}\
, "Name" -> "Number of switching networks with C(2,n) acting on the domain \
and AG(2,2) acting on the range.", "Comments" -> {}, 
 "References" -> {"M. A. Harrison, On the number of classes of switching \
networks, J. Franklin Instit., 276 (1963), 313-327.", "N. J. A. Sloane, A \
Handbook of Integer Sequences, Academic Press, 1973 (includes this \
sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer \
Sequences, Academic Press, 1995 (includes this sequence)."}, 
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000883/b000883.txt\">Table of n, \
a(n) for n = 1..10</a>", "<a href=\"/index/Sw#switching\">Index entries for \
sequences related to switching networks</a>"}, 
 "Formulae" -> {"a(n) = (4^(2^n) - 4*2^(2^n) + 8*2^n + \
10*2^(n+2^n))/(24*2^n). - _Sean A. Irvine_, Jan 24 2012"}, "Examples" -> {}, 
 "CrossReferences" -> {}, "Keywords" -> {"nonn", "easy"}, "Offset" -> {1, 1}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> 
  {"More terms from _Sean A. Irvine_, Jan 23 2012"}, 
 "MathematicaCode" -> {"Table[(4^(2^n)-4*2^(2^n)+8*2^n+10*2^(n+2^n))/(24*2^n)\
,{n,0,11}] (* _Vincenzo Librandi_, Mar 28 2012 *)"}, "MapleCode" -> {}, 
 "OtherCode" -> <|"Magma" -> {"[(4^(2^n)-4*2^(2^n)+8*2^n+10*2^(n+2^n))/(24*2^\
n):n in [1..11]]; // _Vincenzo Librandi_, Mar 28 2012"}, 
   "PARI" -> {"a(n)=my(N=2^n);(2^(2*N-n)-4<<(N-n)+8+10<<N)/24 \\\\ _Charles R \
Greathouse IV_, Mar 28 2012"}|>, "FormerIDs" -> 
  {"M1956", "N0774", "#34", "Sep", "08", "2022", "08:44:28"}, 
 "CrossReferenceIDs" -> {}|>
