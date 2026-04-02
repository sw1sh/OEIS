<|
 "ID" -> "A000039",
 "FormerIDs" -> {"M0629", "N0230"},
 "Revision" -> 31,
 "LastModified" -> "Feb 16 2025 08:32:19",
 "Sequence" -> {1, -2, -3, -5, -6, -10, -11, -17, -21, -27, -33, -46, -53, -68, -82, -104, -123, -154, -179, -221, -262, -314, -369, -446, -515, -614, -715, -845, -977, -1148, -1321, -1544, -1778, -2060, -2361, -2736, -3121, -3592, -4097, -4696, -5340, -6105, -6916, -7882, -8919, -10123, -11429, -12952, -14580},
 "Name" -> "Coefficient of q^(2n) in the series expansion of Ramanujan's mock theta function f(q).",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vaclav Kotesovec, <a href=\"/A000039/b000039.txt\">Table of n, a(n) for n = 0..5000</a> (terms 0..1000 from T. D. Noe)", "L. A. Dragonette, <a href=\"http://dx.doi.org/10.1090/S0002-9947-1952-0049927-8\">Some Asymptotic Formulae for the Mock Theta Series of Ramanujan</a>, Trans. Amer. Math. Soc., 72 (1952), 474-500.", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/MockThetaFunction.html\">Mock Theta Function</a>"},
 "Formulae" -> {"a(n) ~ -exp(Pi*sqrt(n/3)) / (2*sqrt(2*n)). - _Vaclav Kotesovec_, Jun 12 2019"},
 "Examples" -> {},
 "CrossReferences" -> {"A000025(2n)=a(n). Cf. A000199."},
 "Keywords" -> {"sign"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Eric W. Weisstein_"},
 "MathematicaCode" -> {"f[q_, s_] := Sum[q^(n^2)/Product[1+q^k, {k, n}]^2, {n, 0, s}]; Take[CoefficientList[Series[f[q, 100], {q, 0, 100}], q], {1, -1, 2}]"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=if(n<0,0,polcoeff(1+sum(k=1,sqrtint(2*n),x^k^2/prod(i=1,k,1+x^i,1+O(x^(2*n)))^2),2*n))"}
|>,
 "CrossReferenceIDs" -> {"A000025", "A000199"},
 "FormattedWLCode" -> <|
 "DownValues" -> {HoldForm[f[q_, s_] := Sum[q^n^2/Product[1 + q^k, {k, n}]^2, {n, 0, s}]; Take[CoefficientList[Series[f[q, 100], {q, 0, 100}], q], {1, -1, 2}]]}
|>,
 "PureFunction" -> Function[n, SeriesCoefficient[Sum[q^k^2/QPochhammer[-q, q, k]^2, {k, 0, Floor[Sqrt[2*n]]}], {q, 0, 2*n}]],
 "LLMComment" -> "Coefficients of a mock theta function. Uses q-Pochhammer symbol and series expansion.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 49
|>]
|>