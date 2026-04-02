<|
 "ID" -> "A000651",
 "FormerIDs" -> {},
 "Revision" -> 42,
 "LastModified" -> "Nov 05 2025 15:21:39",
 "Sequence" -> {0, 1, 4, 14, 53, 223, 1034, 5221, 28437, 165859, 1029803, 6772850, 46983238, 342509396, 2615606677, 20865444825, 173446634597, 1499111445237, 13445550920288, 124919896067530, 1200320663197275, 11910845573790488},
 "Name" -> "Running time of Takeuchi function.",
 "Comments" -> {},
 "References" -> {"Steven R. Finch, Mathematical Constants, Encyclopedia of Mathematics and its Applications, vol. 94, Cambridge University Press, 2003, Section 5.8, p. 321.", "D. E. Knuth, personal communication.", "V. Lifschitz, editor, Artificial intelligence and mathematical theory of computation. Papers in honor of John McCarthy. Academic Press, Inc., Boston, MA, 1991. See p. 215.", "T. Prellberg, On the asymptotics of Takeuchi numbers, Symbolic computation, number theory, special functions, physics and combinatorics, Kluwer Acad. Publ., Dordrecht, 2001, pp. 231-242. MR 2002m:11016."},
 "Links" -> {"Vaclav Kotesovec, <a href=\"/A000651/b000651.txt\">Table of n, a(n) for n = 0..570</a>", "Paul Barry, <a href=\"https://arxiv.org/abs/1107.5490\">Invariant number triangles, eigentriangles and Somos-4 sequences</a>, arXiv preprint arXiv:1107.5490 [math.CO], 2011.", "T. Prellberg, <a href=\"http://algo.inria.fr/seminars/sem02-03/prellberg1-slides.ps\">On the asymptotic analysis of a class of linear recurrences</a> (slides).", "T. Prellberg, <a href=\"https://arxiv.org/abs/math/0005008\">On the Asymptotics of Takeuchi Numbers</a>, arXiv:math/0005008 [math.CO], 2000.", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/TakeuchiNumber.html\">Takeuchi Number</a>."},
 "Formulae" -> {"G.f. A(z) satisfies A(z-z^2)/z - A(z) = 1/(1-z) + z/(1-z+z^2). (Prellberg).", "Asymptotic growth: a(n) ~ C_T*B(n)*exp(1/2*W(n)^2), where B(n) are the Bell numbers, W(n) the Lambert W function and C_T = 2.2394331040...(Prellberg)."},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A143307."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Typo in formula corrected by _Vaclav Kotesovec_, Sep 16 2013"},
 "MathematicaCode" -> {"a[n_] := a[n] = If[n < 1, 0, Sum[ (2*k)!/k!/(k+1)!, {k, 1, n}] + Sum[ (2*Binomial[n+k-1, k] - Binomial[n+k, k])*a[n-1-k], {k, 0, n-2}]]; Table[a[n], {n, 0, 21}] (* _Jean-François Alcover_, Mar 11 2013, after Pari *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=if(n<1,0,sum(k=1,n,(2*k)!/k!/(k+1)!)+sum(k=0,n-2,(2*binomial(n+k-1,k)-binomial(n+k,k))*a(n-1-k)))"}
|>,
 "CrossReferenceIDs" -> {"A143307"},
 "PureFunction" -> Function[n, Module[{a}, a[m_] := a[m] = If[m < 1, 0, Sum[(2*k)!/k!/(k + 1)!, {k, 1, m}] + Sum[(2*Binomial[m + k - 1, k] - Binomial[m + k, k])*a[m - 1 - k], {k, 0, m - 2}]]; a[n]]],
 "LLMComment" -> "Computes the running time of the Takeuchi function using a recurrence involving Catalan-number-like sums and binomial coefficients.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>