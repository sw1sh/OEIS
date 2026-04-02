<|
 "ID" -> "A000221",
 "FormerIDs" -> {},
 "Revision" -> 50,
 "LastModified" -> "Nov 05 2025 15:35:22",
 "Sequence" -> {5, 25, 29, 85, 89, 145, 42, 20, 4, 16, 37, 58, 89, 145, 42, 20, 4, 16, 37, 58, 89, 145, 42, 20, 4, 16, 37, 58, 89, 145, 42, 20, 4, 16, 37, 58, 89, 145, 42, 20, 4, 16, 37, 58, 89, 145, 42, 20, 4, 16, 37, 58, 89, 145, 42, 20, 4, 16, 37, 58, 89, 145, 42, 20, 4, 16, 37, 58, 89, 145},
 "Name" -> "Take sum of squares of digits of previous term; start with 5.",
 "Comments" -> {"Essentially the same as A080709, cf. formula. - _M. F. Hasler_, May 24 2009", "As the orbit of 5 under A003132, this could as well start with index 0. - _M. F. Hasler_, Apr 27 2018"},
 "References" -> {"R. Honsberger, Ingenuity in Mathematics, Random House, 1970, p. 83.", "James J. Tattersall, Elementary Number Theory in Nine Chapters, Cambridge University Press, 1999, page 25."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000221/b000221.txt\">Table of n, a(n) for n = 1..100</a>", "Arthur Porges, <a href=\"https://www.jstor.org/stable/2304639\">A set of eight numbers</a>, Amer. Math. Monthly 52 (1945), 379-382.", "<a href=\"/index/Rec#order_08\">Index entries for linear recurrences with constant coefficients</a>, signature (0,0,0,0,0,0,0,1)."},
 "Formulae" -> {"Ultimately periodic with period 8.", "a(n) = A080709(n) for n >= 5. - _M. F. Hasler_, May 24 2009", "a(n+1) = A003132(a(n)). - _Reinhard Zumkeller_, Dec 19 2011"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A003132 (the iterated map), A003621, A039943, A099645, A031176, A007770, A000216 (starting with 2), A000218 (starting with 3), A080709 (starting with 4), A008460 (starting with 6), A008462 (starting with 8), A008463 (starting with 9), A139566 (starting with 15), A122065 (starting with 74169). - _M. F. Hasler_, May 24 2009"},
 "Keywords" -> {"nonn", "base", "easy", "nice"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"NestList[Plus @@ IntegerDigits[ # ]^2 &, 5, 50]", "PadRight[{5,25,29,85},120,{4,16,37,58,89,145,42,20}] (* _Harvey P. Dale_, Jan 14 2022 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"A000221(n)=[20,4,16,37,58,89,145,42,5,25,29,85][n%8+8^(n<5)] \\\\ _M. F. Hasler_, May 24 2009, edited Apr 27 2018"},
 "Magma" -> {"[5, 25, 29, 85] cat &cat[[89, 145, 42, 20, 4, 16, 37, 58]: n in [0..17]]; // _Vincenzo Librandi_, Jan 29 2013"},
 "Haskell" -> {"a000221 n = a000221_list !! (n-1)\na000221_list = iterate a003132 5\n-- _Reinhard Zumkeller_, Mar 04 2013"}
|>,
 "CrossReferenceIDs" -> {"A000216", "A000218", "A003132", "A003621", "A007770", "A008460", "A008462", "A008463", "A031176", "A039943", "A080709", "A099645", "A122065", "A139566"},
 "PureFunction" -> Function[n, PadRight[{5, 25, 29, 85}, 120, {4, 16, 37, 58, 89, 145, 42, 20}][[n]]],
 "LLMComment" -> "Sequence starting at 5 under iteration of sum-of-squares-of-digits; ultimately periodic with period 8 cycle {4,16,37,58,89,145,42,20}, computed via PadRight with the known cycle.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 70
|>]
|>