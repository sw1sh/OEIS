<|
 "ID" -> "A000419",
 "FormerIDs" -> {},
 "Revision" -> 39,
 "LastModified" -> "Jan 09 2026 23:25:53",
 "Sequence" -> {3, 6, 11, 12, 14, 19, 21, 22, 24, 27, 30, 33, 35, 38, 42, 43, 44, 46, 48, 51, 54, 56, 57, 59, 62, 66, 67, 69, 70, 75, 76, 77, 78, 83, 84, 86, 88, 91, 93, 94, 96, 99, 102, 105, 107, 108, 110, 114, 115, 118, 120, 123, 126, 129, 131, 132, 133, 134, 138, 139, 140, 141, 142},
 "Name" -> "Numbers that are the sum of 3 but no fewer nonzero squares.",
 "Comments" -> {"A002828(a(n)) = 3; A025427(a(n)) > 0. - _Reinhard Zumkeller_, Feb 26 2015"},
 "References" -> {"Elena Deza and Michel Marie Deza, Figurate numbers, World Scientific Publishing (2012), page 305.", "G. H. Hardy and E. M. Wright, An Introduction to the Theory of Numbers. 3rd ed., Oxford Univ. Press, 1954, p. 311."},
 "Links" -> {"Ray Chandler, <a href=\"/A000419/b000419.txt\">Table of n, a(n) for n = 1..10000</a>", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/SquareNumber.html\">Square Number.</a>", "<a href=\"/index/Su#ssq\">Index entries for sequences related to sums of squares</a>"},
 "Formulae" -> {"Legendre: a nonnegative integer is a sum of three (or fewer) squares iff it is not of the form 4^k m with m == 7 (mod 8)."},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000378, A000408, A000415, A002828, A004215, A025427."},
 "Keywords" -> {"nonn", "nice", "easy"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_ and _J. H. Conway_",
 "Extensions" -> {"More terms from Arlin Anderson (starship1(AT)gmail.com)"},
 "MathematicaCode" -> {"Select[Range[150],SquaresR[3,#]>0&&SquaresR[2,#]==0&] (* _Harvey P. Dale_, Nov 01 2011 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000419 n = a000419_list !! (n-1)\na000419_list = filter ((== 3) . a002828) [1..]\n-- _Reinhard Zumkeller_, Feb 26 2015"},
 "PARI" -> {"is(n)=my(f=factor(n)); for(i=1, #f[, 1], if(f[i, 2]%2 && f[i, 1]%4==3, return( n/4^valuation(n,4)%8 !=7 ))); 0 \\\\ _Charles R Greathouse IV_, Feb 07 2017"},
 "Python" -> {"from math import isqrt\ndef aupto(lim):\nsquares = [k*k for k in range(1, isqrt(lim)+2) if k*k <= lim]\nsum2sqs = set(a+b for i, a in enumerate(squares) for b in squares[i:])\nsum3sqs = set(a+b for a in sum2sqs for b in squares)\nreturn sorted(set(range(lim+1)) & (sum3sqs - sum2sqs - set(squares)))\nprint(aupto(142)) # _Michael S. Branicky_, Mar 06 2021"}
|>,
 "CrossReferenceIDs" -> {"A000378", "A000408", "A000415", "A002828", "A004215", "A025427"},
 "PureFunction" -> Function[n, Select[Range[10000], SquaresR[3, #1] > 0 && SquaresR[2, #1] == 0 & ][[n]]],
 "LLMComment" -> "Numbers that are sums of exactly 3 nonzero squares (not fewer); computed by selecting integers where SquaresR[3,n]>0 but SquaresR[2,n]=0, finding the nth such number.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 63
|>]
|>