<|
 "ID" -> "A000661",
 "FormerIDs" -> {},
 "Revision" -> 24,
 "LastModified" -> "Feb 01 2022 01:09:28",
 "Sequence" -> {1, 0, 1, 1, 2, 6, 17, 62, 259, 1230, 6592, 39313, 258575, 1860318, 14538245, 122670593, 1111715644, 10771412394, 111125142979, 1216309735378, 14078811306851, 171837279141312, 2205768169095338, 29707098687614285},
 "Name" -> "Shifts 2 places left under boustrophedon transform.",
 "Comments" -> {},
 "References" -> {"G. W. Hill, Acta Mathematica, VIII (1886)."},
 "Links" -> {"Vaclav Kotesovec, <a href=\"/A000661/b000661.txt\">Table of n, a(n) for n = 0..480</a>", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A 44-54 1996 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"http://neilsloane.com/doc/sg.txt\">My favorite integer sequences</a>, in Sequences and their Applications (Proceedings of SETA '98).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"E.g.f. satisfies: A''(x) - (sec(x)+tan(x))*A(x) = 0 [G. W. Hill, 1886]. - _Sergei N. Gladkovskii_, Jun 12 2015", "a(n) ~ n! * c * 2^n / (n^2 * Pi^n), where c = 21.874759697041762375842937403900898702204499795794357035182354071514... . - _Vaclav Kotesovec_, Jun 12 2015"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "eigen"},
 "Offset" -> {0, 5},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"nmax = 30; sectan = Normal[Series[Sec[x] + Tan[x], {x, 0, nmax+1}]]; Subscript[a,0]=1; Subscript[a,1]=0; egf = Sum[Subscript[a,k]*x^k, {k,0,nmax+1}]; Table[Subscript[a,k]*k!, {k,0,nmax}] /.Solve[Take[CoefficientList[Expand[ sectan*egf - D[egf,{x,2}]],x], nmax-1] == ConstantArray[0, nmax-1]][[1]] (* _Vaclav Kotesovec_, Jun 12 2015 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Shifts 2 places left under boustrophedon transform; translated from the Java implementation.",
 "SequenceClassification" -> "Recursive",
 "PureFunction" -> Function[n, If[n == 0, 1, If[n == 1, 0, Module[{a = {1, 0}, prev = {}, row, p, m}, For[m = 0, m <= n, m++, row = {}; p = a[[m + 1]]; AppendTo[row, p]; If[m >= 1, Do[p = p + prev[[m - k + 1]]; AppendTo[row, p], {k, 1, m}]]; prev = row; If[m + 1 > Length[a], AppendTo[a, prev[[m + 1]]]]]; a[[n + 1]]]]]]
|>