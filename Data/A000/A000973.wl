<|"ID" -> "A000973", "Sequence" -> {1, 15, 99, 429, 1430, 3978, 9690, 21318, 
   43263, 82225, 148005, 254475, 420732, 672452, 1043460, 1577532, 2330445, 
   3372291, 4790071, 6690585, 9203634, 12485550, 16723070, 22137570, 
   28989675, 37584261, 48275865, 61474519, 77652024, 97348680, 121180488, 
   149846840}, "Name" -> "Fermat coefficients.", "Comments" -> {}, 
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic \
Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, \
The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this \
sequence)."}, "Links" -> {"Vincenzo Librandi, <a \
href=\"/A000973/b000973.txt\">Table of n, a(n) for n = 8..1000</a>", "R. P. \
Loh, A. G. Shannon, and A. F. Horadam, <a \
href=\"/A000969/a000969.pdf\">Divisibility Criteria and Sequence Generators \
Associated with Fermat Coefficients</a>, Preprint, 1980.", "P. A. Piza, <a \
href=\"https://www.jstor.org/stable/3029103\">Fermat coefficients</a>, Math. \
Mag., 27 (1954), 141-146.", "Simon Plouffe, <a \
href=\"https://arxiv.org/abs/0911.4975\">Approximations de s\[EAcute]ries \
g\[EAcute]n\[EAcute]ratrices et quelques conjectures</a>, Dissertation, \
Universit\[EAcute] du Qu\[EAcute]bec \[AGrave] Montr\[EAcute]al, 1992; \
arXiv:0911.4975 [math.NT], 2009.", "Simon Plouffe, <a \
href=\"/A000051/a000051_2.pdf\">1031 Generating Functions</a>, Appendix to \
Thesis, Montreal, 1992.", "<a href=\"/index/Rec#order_08\">Index entries for \
linear recurrences with constant coefficients</a>, signature \
(8,-28,56,-70,56,-28,8,-1)."}, "Formulae" -> {"a(n) = binomial(2*n-8, 7)/8.", 
   "G.f.: (x^8)*(1+7*x+7*x^2+x^3)/(1-x)^8.", "G.f.: A(x) = \
(1+7*x+7*x^2+x^3)/(x-1)^8 = 1 + 45*x/(G(0)-45*x), |x|<1; if |x|>1, G(0)=45*x; \
G(k) = (k+1)*(2*k+3) + x*(k+5)*(2*k+9) - \
x*(k+1)*(k+6)*(2*k+3)*(2*k+11)/G(k+1); (continued fraction Euler's 1st kind, \
1-step). - _Sergei N. Gladkovskii_, Jun 15 2012", 
   "a(n) = A258708(n,n-8). - _Reinhard Zumkeller_, Jun 23 2015", 
   "From _Amiram Eldar_, Nov 02 2025: (Start)", 
   "Sum_{n>=8} 1/a(n) = 6216/5 - 1792*log(2).", 
   "Sum_{n>=8} (-1)^n/a(n) = 1764/5 - 112*Pi. (End)"}, "Examples" -> {}, 
 "CrossReferences" -> {"Cf. A053129, A258708."}, 
 "Keywords" -> {"nonn", "easy"}, "Offset" -> {8, 2}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> 
  {"More terms from _David W. Wilson_, Oct 11 2000"}, 
 "MathematicaCode" -> {"CoefficientList[Series[(1+7*x+7*x^2+x^3)/(1-x)^8,{x,0\
,40}],x] (* _Vincenzo Librandi_, Apr 10 2012 *)"}, 
 "MapleCode" -> {"A000973:=(z+1)*(z**2+6*z+1)/(z-1)**8; # conjectured by \
_Simon Plouffe_ in his 1992 dissertation", "A000973:=n->binomial(2*n-8, 7)/8; \
seq(A000973(n), n=8..40); # _Wesley Ivan Hurt_, Apr 16 2014"}, 
 "OtherCode" -> 
  <|"Magma" -> 
    {"[Binomial(2*n-8, 7)/8: n in [8..40]]; // _Vincenzo Librandi_, Apr 10 \
2012"}, "Haskell" -> 
    {
     "a000973 n = a258708 n (n - 8)  -- _Reinhard Zumkeller_, Jun 23 2015"}|>\
, "FormerIDs" -> {"M4976", "N2137", "#72", "Nov", "05", "2025", "15:35:23"}, 
 "CrossReferenceIDs" -> {"A053129", "A258708"}|>
