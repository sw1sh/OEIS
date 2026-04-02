<|
 "ID" -> "A000855",
 "FormerIDs" -> {},
 "Revision" -> 42,
 "LastModified" -> "Oct 18 2025 03:04:08",
 "Sequence" -> {1, 2, 4, 8, 16, 32, 64, 28, 56, 12, 24, 48, 96, 92, 84, 68, 36, 72, 44, 88, 76, 52, 4, 8, 16, 32, 64, 28, 56, 12, 24, 48, 96, 92, 84, 68, 36, 72, 44, 88, 76, 52, 4, 8, 16, 32, 64, 28, 56, 12, 24, 48, 96, 92, 84, 68, 36, 72, 44, 88, 76, 52, 4, 8, 16, 32, 64, 28, 56, 12, 24, 48, 96, 92, 84, 68, 36, 72, 44, 88, 76, 52},
 "Name" -> "Final two digits of 2^n.",
 "Comments" -> {"Has period 20 (starting with a(2)=4)."},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000855/b000855.txt\">Table of n, a(n) for n = 0..1000</a>", "<a href=\"/index/Fi#final\">Index entries for sequences related to final digits of numbers</a>", "<a href=\"/index/Rec#order_11\">Index entries for linear recurrences with constant coefficients</a>, signature (1,0,0,0,0,0,0,0,0,-1,1)."},
 "Formulae" -> {"G.f.: -(50*x^12 +25*x^11 +13*x^10 -44*x^9 +28*x^8 -36*x^7 +32*x^6 +16*x^5 +8*x^4 +4*x^3 +2*x^2 +x +1) / ((x -1)*(x^2 +1)*(x^8 -x^6 +x^4 -x^2 +1)). - _Colin Barker_, Dec 01 2014", "For n > 13: a(n) = a(n-1) - a(n-10) + a(n-11). - _Ray Chandler_, Aug 09 2025"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000689, A126605."},
 "Keywords" -> {"nonn", "base", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"PowerMod[2,Range[0,60],100] (* _Harvey P. Dale_, Jan 05 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=lift(Mod(2,100)^n) \\\\ _Charles R Greathouse IV_, Dec 28 2012"}
|>,
 "CrossReferenceIDs" -> {"A000689", "A126605"},
 "PureFunction" -> Function[n, PowerMod[2, n, 100]],
 "LLMComment" -> "Computes the last two digits of 2^n as 2^n mod 100, using PowerMod for efficient modular exponentiation.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 82
|>]
|>