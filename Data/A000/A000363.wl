<|
 "ID" -> "A000363",
 "FormerIDs" -> {"M4018", "N1666"},
 "Revision" -> 33,
 "LastModified" -> "Nov 09 2024 17:01:01",
 "Sequence" -> {5, 61, 479, 3111, 18270, 101166, 540242, 2819266, 14494859, 73802835, 373398489, 1881341265, 9453340172, 47417364268, 237571096820, 1189405165908, 5951965440609, 29775517732665, 148927275340835, 744793282001995},
 "Name" -> "Number of permutations of [n] with exactly 2 increasing runs of length at least 2.",
 "Comments" -> {},
 "References" -> {"F. N. David, M. G. Kendall and D. E. Barton, Symmetric Function and Allied Tables, Cambridge, 1966, p. 260.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000363/b000363.txt\">Table of n, a(n) for n = 4..1000</a>", "Shaoshi Chen, Hanqian Fang, Sergey Kitaev, and Candice X.T. Zhang, <a href=\"https://arxiv.org/abs/2411.02897\">Patterns in Multi-dimensional Permutations</a>, arXiv:2411.02897 [math.CO], 2024. See p. 7.", "<a href=\"/index/Rec#order_06\">Index entries for linear recurrences with constant coefficients</a>, signature (14,-75,196,-263,174,-45)."},
 "Formulae" -> {"From _Vaclav Kotesovec_, Nov 19 2012: (Start)", "a(n) = (5^n-(2*n-1)*3^n+2*n^2-2*n-2)/16.", "G.f.: -x^4*(9*x-5)/((x-1)^3*(3*x-1)^2*(5*x-1)). (End)", "E.g.f.: exp(x)*(exp(4*x) + exp(2*x)*(1 - 6*x) - 2*(1 - x^2))/16. - _Stefano Spezia_, Nov 09 2024"},
 "Examples" -> {},
 "CrossReferences" -> {"Contribution from _Johannes W. Meijer_, May 24 2009: (Start)", "The a(n) sequence equals the third left hand column of A008971.", "The a(2*n) sequence equals the third left hand column of A160486.", "(End)"},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {4, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms and better definition from _Jon E. Schoenfield_, Mar 25 2010"},
 "MathematicaCode" -> {"Table[(5^n-(2*n-1)*3^n+2*n^2-2*n-2)/16,{n,4,20}] (* _Vaclav Kotesovec_, Nov 19 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Magma" -> {"[(5^n-(2*n-1)*3^n+2*n^2-2*n-2)/16: n in [4..30]]; // _Vincenzo Librandi_, May 03 2013"}
|>,
 "CrossReferenceIDs" -> {"A008971", "A160486"},
 "PureFunction" -> Function[n, (5^n - (2*n - 1)*3^n + 2*n^2 - 2*n - 2)/16],
 "LLMComment" -> "Counts permutations of [n] with exactly 2 increasing runs of length >= 2, using the closed form (5^n - (2n-1)*3^n + 2n^2 - 2n - 2)/16 (offset: n=4 gives first term).",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 20
|>]
|>