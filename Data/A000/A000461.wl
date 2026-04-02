<|
 "ID" -> "A000461",
 "FormerIDs" -> {},
 "Revision" -> 53,
 "LastModified" -> "Feb 16 2025 08:32:21",
 "Sequence" -> {1, 22, 333, 4444, 55555, 666666, 7777777, 88888888, 999999999, 10101010101010101010, 1111111111111111111111, 121212121212121212121212, 13131313131313131313131313, 1414141414141414141414141414, 151515151515151515151515151515, 16161616161616161616161616161616},
 "Name" -> "Concatenate n n times.",
 "Comments" -> {},
 "References" -> {"F. Smarandache, \"Properties of the numbers\", Univ. of Craiova Archives, 1975; Arizona State University Special Collections, Tempe, AZ."},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000461/b000461.txt\">Table of n, a(n) for n = 1..333</a>", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/SmarandacheSequences.html\">Smarandache Sequences</a>"},
 "Formulae" -> {"a(n) = n*(10^(n*L(n))-1)/(10^L(n)-1) where L(n) = A004216(n)+1 = floor(log_10(10n)). - _Henry Bottomley_, Jun 01 2000", "A055642(a(n)) = n * A055642(n). - _Reinhard Zumkeller_, Apr 26 2011", "a(n) = Sum_{i=0..n-1} (n*10^(i*(floor(log(10, n)) + 1))). - _José de Jesús Camacho Medina_, Dec 10 2014"},
 "Examples" -> {"From _Bruno Berselli_, Oct 05 2018: (Start)", ".         1 * 9 = 09", ".        22 * 9 = 198", ".       333 * 9 = 2997", ".      4444 * 9 = 39996", ".     55555 * 9 = 499995", ".    666666 * 9 = 5999994", ".   7777777 * 9 = 69999993", ".  88888888 * 9 = 799999992", ". 999999999 * 9 = 8999999991", "(End)"},
 "CrossReferences" -> {"Cf. A048376, A053422."},
 "Keywords" -> {"nonn", "base", "easy"},
 "Offset" -> {1, 2},
 "Author" -> "John Radu (Suttones(AT)aol.com)",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[Sum[(n)*10^(i*(Floor[Log[10, n]] + 1)), {i, 0, n - 1}], {n, 1, 30}] (* _José de Jesús Camacho Medina_, Dec 10 2014 *)", "Table[FromDigits[Flatten[IntegerDigits/@Table[n,{n}]]],{n,15}] (* _Harvey P. Dale_, Mar 01 2015 *)", "Table[FromDigits[PadRight[{},n IntegerLength[n],IntegerDigits[n]]],{n,15}] (* _Harvey P. Dale_, Jun 19 2016 *)"},
 "MapleCode" -> {"a:= n-> parse(cat(n$n)):", "seq(a(n), n=1..20);  # _Alois P. Heinz_, Apr 26 2011"},
 "OtherCode" -> <|
 "Haskell" -> {"a000461 n = (read $ concat $ replicate n $ show n) :: Integer\n-- _Reinhard Zumkeller_, Apr 26 2011"},
 "PARI" -> {"a(n) = eval(concat(apply(x->Str(x), vector(n, k, n)))); \\\\ _Michel Marcus_, Oct 05 2018; Feb 12 2023"},
 "Python" -> {"def a(n): return int(str(n)*n)\nprint([a(n) for n in range(1, 17)]) # _Michael S. Branicky_, Jan 22 2021"}
|>,
 "CrossReferenceIDs" -> {"A048376", "A053422"},
 "PureFunction" -> Function[n, n*((10^(n*(Floor[Log[10, n]] + 1)) - 1)/(10^(Floor[Log[10, n]] + 1) - 1))],
 "LLMComment" -> "Concatenates n with itself n times using the closed-form formula n*(10^(n*L)-1)/(10^L-1) where L=floor(log10(n))+1 is the digit length of n.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 16
|>]
|>