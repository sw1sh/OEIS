<|
 "ID" -> "A000231",
 "FormerIDs" -> {"M2702", "N1083"},
 "Revision" -> 48,
 "LastModified" -> "Nov 03 2025 02:46:18",
 "Sequence" -> {2, 3, 7, 46, 4336, 134281216, 288230380379570176, 2658455991569831764110243006194384896, 452312848583266388373324160190187140390789016525312000869601987902398529536},
 "Name" -> "Number of inequivalent Boolean functions of n variables under action of complementing group.",
 "Comments" -> {"The next term has 152 digits. - _Harvey P. Dale_, Jun 21 2011"},
 "References" -> {"M. A. Harrison, Introduction to Switching and Automata Theory. McGraw Hill, NY, 1965, p. 143.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (Includes this sequence, correctly, although in the Preface on page viii 4336 is mis-typed as 4436)."},
 "Links" -> {"Michael De Vlieger, <a href=\"/A000231/b000231.txt\">Table of n, a(n) for n = 0..11</a>", "R. L. Ashenhurst, <a href=\"https://doi.org/10.1145/609784.609825\">The application of counting techniques</a>, Proc. ACM Nat. Mtg., Pittsburg, 1952, 293-305.", "Steven R. Finch, <a href=\"https://doi.org/10.1017/9781316997741\">Mathematical Constants II</a>, Encyclopedia of Mathematics and Its Applications, Cambridge University Press, Cambridge, 2018.", "M. A. Harrison, <a href=\"https://www.jstor.org/stable/2946322\">The number of transitivity sets of Boolean functions</a>, J. Soc. Indust. Appl. Math., 11 (1963), 806-828.", "<a href=\"/index/Bo#Boolean\">Index entries for sequences related to Boolean functions</a>"},
 "Formulae" -> {"a(n) = (2^(2^n)+(2^n-1)*2^(2^(n-1)))/2^n."},
 "Examples" -> {"From _Michael B. Porter_, Oct 31 2025: (Start)", "The a(2) = 7 classes of functions for two variables x and y are", "{0},", "{1},", "{x, ~x},", "{y, ~y},", "{x OR y, ~x OR y, x OR ~y, ~x OR ~y},", "{x XOR y, ~x XOR y}, and", "{x AND y, ~x AND y, x AND ~y, ~x AND ~y}. (End)"},
 "CrossReferences" -> {"Cf. A051502.", "Row sums of A054724."},
 "Keywords" -> {"easy", "nonn", "nice"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Vladeta Jovovic_, Apr 20 2000", "a(0)=2 prepended by _Alois P. Heinz_, Jan 27 2023"},
 "MathematicaCode" -> {"Table[(2^(2^n)+(2^n-1)*2^(2^(n-1)))/2^n,{n,10}] (* _Harvey P. Dale_, Jun 21 2011 *)"},
 "MapleCode" -> {"a:= n-> (2^(2^n)+(2^n-1)*2^(2^(n-1)))/2^n:", "seq(a(n), n=0..8);  # _Alois P. Heinz_, Jan 27 2023"},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=(2^(2^n-n)+(2^n-1)*2^(2^(n-1)-n)) \\\\ _Charles R Greathouse IV_, Jul 29 2016"}
|>,
 "CrossReferenceIDs" -> {"A051502", "A054724"},
 "PureFunction" -> Function[n, (2^2^n + (2^n - 1)*2^2^(n - 1))/2^n],
 "LLMComment" -> "Counts inequivalent Boolean functions of n variables under the complementing group, using the closed-form formula (2^(2^n) + (2^n-1)*2^(2^(n-1)))/2^n.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 9
|>]
|>