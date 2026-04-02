<|
 "ID" -> "A000401",
 "FormerIDs" -> {},
 "Revision" -> 50,
 "LastModified" -> "Jan 24 2026 20:10:52",
 "Sequence" -> {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 47, 48, 49, 50, 51, 52, 53, 54, 55, 57, 58, 59, 60, 61, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76},
 "Name" -> "Numbers of form x^2 + y^2 + 2*z^2.",
 "Comments" -> {"Numbers represented by quadratic form with Gram matrix [ 1, 0, 0; 0, 1, 0; 0, 0, 2 ].", "These are the numbers not of the form 4^k*(16*m + 14). [Dickson] - _Everett W. Howe_, May 18 2008", "The asymptotic density of this sequence is 11/12. - _Amiram Eldar_, Mar 29 2025"},
 "References" -> {"Wacław Sierpiński, Elementary Theory of Numbers, (Ed. A. Schinzel), North-Holland, 1988, see Exercise 4 on p. 395."},
 "Links" -> {"T. D. Noe, <a href=\"/A000401/b000401.txt\">Table of n, a(n) for n = 1..1000</a>", "L. E. Dickson, <a href=\"https://doi.org/10.1090/S0002-9904-1927-04312-9\">Integers represented by positive ternary quadratic forms</a>, Bull. Amer. Math. Soc. 33 (1927), 63-70.", "Gabriele Nebe and N. J. A. Sloane, <a href=\"http://www.math.rwth-aachen.de/~Gabriele.Nebe/LATTICES/tetragonalP.html\">Home page for this lattice</a>."},
 "Formulae" -> {"a(n) = 12n/11 + O(log n). - _Charles R Greathouse IV_, Jan 24 2026"},
 "Examples" -> {},
 "CrossReferences" -> {"Complement of A055039."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {1, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _James Sellers_, May 31 2000"},
 "MathematicaCode" -> {"q=16;imax=q^2;Select[Union[Flatten[Table[x^2+y^2+2*z^2,{z,0,q},{y,0,q},{x,0,q}]]],#<=imax&] (* _Vladimir Joseph Stephan Orlovsky_, Apr 19 2011 *)", "Select[Range[0, 100], Mod[# / 4^IntegerExponent[#, 4], 16] != 14 &] (* _Amiram Eldar_, Mar 29 2025 *)"},
 "MapleCode" -> {"L := [seq(0,i=1..1)]: for x from 0 to 20 do for y from 0 to 20 do for z from 0 to 20 do if member(x^2+y^2+2*z^2, L)=false then L := [op(L), x^2+y^2+2*z^2] fi: od: od: od: L2 := sort(L): for i from 1 to 100 do printf(`%d,`,L2[i]) od:"},
 "OtherCode" -> <|
 "Python" -> {"def A000401(n):\ndef f(x): return n-1+sum(((x>>i)-7>>3)+1 for i in range(1,x.bit_length(),2))\nm, k = n-1, f(n-1)\nwhile m != k: m, k = k, f(k)\nreturn m # _Chai Wah Wu_, Feb 24 2025"}
|>,
 "CrossReferenceIDs" -> {"A055039"},
 "PureFunction" -> Function[n, Select[Range[0, Round[12*(n + 10)]], Mod[#1/4^IntegerExponent[#1, 4], 16] != 14 & ][[n]]],
 "LLMComment" -> "Numbers representable as x^2+y^2+2z^2; uses the characterization that n is NOT of this form iff n/4^v(n) == 14 mod 16, filtering non-negative integers.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 72
|>]
|>