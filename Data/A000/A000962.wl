<|"ID" -> "A000962", "Sequence" -> {1, 0, 0, 1, 2, 5, 15, 32, 99, 210, 650, 
   1379, 4268, 9055, 28025, 59458, 184021, 390420, 1208340, 2563621, 7934342, 
   16833545, 52099395, 110534372, 342101079, 725803590, 2246343710, 
   4765855559, 14750202128, 31294112515, 96854484845, 205487024518, 
   635977131241}, "Name" -> "The convergent sequence A_n for the ternary \
continued fraction (3,1;2,2) of period 2.", "Comments" -> {}, 
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic \
Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, \
The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this \
sequence)."}, "Links" -> {"Vincenzo Librandi, <a \
href=\"/A000962/b000962.txt\">Table of n, a(n) for n = 0..1000</a>", "D. N. \
Lehmer, <a href=\"/A000962/a000962.pdf\">On ternary continued fractions</a> \
(Annotated scanned copy)", "D. N. Lehmer, <a \
href=\"https://www.jstage.jst.go.jp/article/tmj1911/37/0/37_0_436/_article/-c\
har/ja/\">On ternary continued fractions</a>, Tohoku Math. J., 37 (1933), \
436-445.", "Simon Plouffe, <a \
href=\"https://arxiv.org/abs/0911.4975\">Approximations de s\[EAcute]ries \
g\[EAcute]n\[EAcute]ratrices et quelques conjectures</a>, Dissertation, \
Universit\[EAcute] du Qu\[EAcute]bec \[AGrave] Montr\[EAcute]al, 1992; \
arXiv:0911.4975 [math.NT], 2009.", "Simon Plouffe, <a \
href=\"/A000051/a000051_2.pdf\">1031 Generating Functions</a>, Appendix to \
Thesis, Montreal, 1992", "<a href=\"/index/Rec#order_06\">Index entries for \
linear recurrences with constant coefficients</a>, signature (0,7,0,-3,0,1)."}\
, "Formulae" -> 
  {"G.f.: (-2x^5 + 5x^4 + x^3 - 7x^2 + 1)/(-x^6 + 3x^4 - 7x^2 + 1)."}, 
 "Examples" -> {}, "CrossReferences" -> {"Cf. A000963, A000964."}, 
 "Keywords" -> {"nonn", "easy"}, "Offset" -> {0, 5}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> {}, 
 "MathematicaCode" -> {"CoefficientList[Series[(-2x^5+5x^4+x^3-7x^2+1)/(-x^6+\
3x^4-7x^2+1),{x,0,30}],x] (* _Vincenzo Librandi_, Apr 10 2012 *)", "LinearRec\
urrence[{0,7,0,-3,0,1},{1,0,0,1,2,5},40] (* _Harvey P. Dale_, Jun 28 2020 *)"}\
, "MapleCode" -> {"A000962:=(z+1)*(2*z**4-7*z**3+6*z**2+z-1)/(-1+7*z**2-3*z**\
4+z**6); # conjectured by _Simon Plouffe_ in his 1992 dissertation", "a:= n-> \
(Matrix([[5,2,1,0,0,1]]). Matrix(6, (i,j)-> if (i=j-1) then 1 elif j=1 then \
[0, 7, 0, -3, 0, 1][i] else 0 fi)^n)[1,6]: seq(a(n), n=0..35); # _Alois P. \
Heinz_, Aug 26 2008"}, "OtherCode" -> 
  <|"PARI" -> {"Vec((-2*x^5+5*x^4+x^3-7*x^2+1)/(-x^6+3*x^4-7*x^2+1)+O(x^99)) \
\\\\ _Charles R Greathouse IV_, Apr 10 2012"}|>, 
 "FormerIDs" -> {"M1473", "N0582", "#48", "Apr", "13", "2022", "13:25:15"}, 
 "CrossReferenceIDs" -> {"A000963", "A000964"}|>
