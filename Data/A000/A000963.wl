<|"ID" -> "A000963", "Sequence" -> {0, 1, 0, 3, 7, 16, 49, 104, 322, 683, 
   2114, 4485, 13881, 29450, 91147, 193378, 598500, 1269781, 3929940, 
   8337783, 25805227, 54748516, 169445269, 359496044, 1112631142, 2360564543, 
   7305887414, 15500212185, 47972763741, 101779287710, 315004315087, 
   668314941958, 2068417801800}, "Name" -> "The convergent sequence B_n for \
the ternary continued fraction (3,1;2,2) of period 2.", "Comments" -> {}, 
 "References" -> {"D. N. Lehmer, On ternary continued fractions, Tohoku Math. \
J., 37 (1933), 436-445.", "N. J. A. Sloane, A Handbook of Integer Sequences, \
Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon \
Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 \
(includes this sequence)."}, "Links" -> {"Vincenzo Librandi, <a \
href=\"/A000963/b000963.txt\">Table of n, a(n) for n = 0..1000</a>", "D. N. \
Lehmer, <a href=\"/A000962/a000962.pdf\">On ternary continued fractions</a> \
(Annotated scanned copy)", "Simon Plouffe, <a \
href=\"https://arxiv.org/abs/0911.4975\">Approximations de s\[EAcute]ries \
g\[EAcute]n\[EAcute]ratrices et quelques conjectures</a>, Dissertation, \
Universit\[EAcute] du Qu\[EAcute]bec \[AGrave] Montr\[EAcute]al, 1992; \
arXiv:0911.4975 [math.NT], 2009.", "Simon Plouffe, <a \
href=\"/A000051/a000051_2.pdf\">1031 Generating Functions</a>, Appendix to \
Thesis, Montreal, 1992", "<a href=\"/index/Rec#order_06\">Index entries for \
linear recurrences with constant coefficients</a>, signature (0,7,0,-3,0,1)."}\
, "Formulae" -> 
  {"G.f.: (-2x^5 + 7x^4 - 4x^3 + x)/(-x^6 + 3x^4 - 7x^2 + 1)."}, 
 "Examples" -> {}, "CrossReferences" -> {"Cf. A000962, A000964."}, 
 "Keywords" -> {"nonn", "cofr", "easy"}, "Offset" -> {0, 4}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> {}, 
 "MathematicaCode" -> {"CoefficientList[Series[(-2x^5+7x^4-4x^3+x)/(-x^6+3x^4\
-7x^2+1),{x,0,40}],x] (* _Vincenzo Librandi_, Apr 11 2012 *)", "LinearRecurre\
nce[{0,7,0,-3,0,1},{0,1,0,3,7,16},30] (* _Harvey P. Dale_, Sep 06 2021 *)"}, 
 "MapleCode" -> {"A000963:=z*(-1+4*z**2-7*z**3+2*z**4)/(-1+7*z**2-3*z**4+z**6\
); # conjectured by _Simon Plouffe_ in his 1992 dissertation", "a:= n-> \
(Matrix([[16,7,3,0,1,0]]). Matrix(6, (i,j)-> if (i=j-1) then 1 elif j=1 then \
[0, 7, 0, -3, 0, 1][i] else 0 fi)^n)[1,6]: seq(a(n), n=0..24); # _Alois P. \
Heinz_, Aug 26 2008"}, "OtherCode" -> <||>, 
 "FormerIDs" -> {"M2660", "N1062", "#39", "Nov", "09", "2025", "20:12:47"}, 
 "CrossReferenceIDs" -> {"A000962", "A000964"}|>
