<|
 "ID" -> "A000020",
 "Sequence" -> {2, 1, 2, 2, 6, 6, 18, 16, 48, 60, 176, 144, 630, 756, 1800, 2048, 7710, 7776, 27594, 24000, 84672, 120032, 356960, 276480, 1296000, 1719900, 4202496, 4741632, 18407808, 17820000, 69273666, 67108864, 211016256, 336849900, 929275200, 725594112, 3697909056},
 "Name" -> "Number of primitive polynomials of degree n over GF(2) (version 2).",
 "Comments" -> {"The initial 2 should really be a 1. See A011260 for official version."},
 "References" -> {"E. R. Berlekamp, Algebraic Coding Theory, McGraw-Hill, NY, 1968, p. 84.", "T. L. Booth, An analytical representation of signals in sequential networks, pp. 301-3240 of Proceedings of the Symposium on Mathematical Theory of Automata. New York, N.Y., 1962. Microwave Research Institute Symposia Series, Vol. XII; Polytechnic Press of Polytechnic Inst. of Brooklyn, Brooklyn, N.Y. 1963 xix+640 pp. See p. 303.", "W. W. Peterson and E. J. Weldon, Jr., Error-Correcting Codes. MIT Press, Cambridge, MA, 2nd edition, 1972, p. 476.", "M. P. Ristenblatt, Pseudo-Random Binary Coded Waveforms, pp. 274-314 of R. S. Berkowitz, editor, Modern Radar, Wiley, NY, 1965; see p. 296."},
 "Links" -> {"David W. Wilson, <a href=\"/A000020/b000020.txt\">Table of n, a(n) for n = 1..400</a>", "R. Church, <a href=\"https://www.jstor.org/stable/1968675\">Tables of irreducible polynomials for the first four prime moduli</a>, Annals Math., 36 (1935), 198-209.", "S. V. Duzhin and D. V. Pasechnik, <a href=\"https://pdmi.ras.ru/pub/publicat/znsl/v421/p081.pdf\">Groups acting on necklaces and sandpile groups</a>, 2014. See p. 92. - _N. J. A. Sloane_, Jun 30 2014"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A058947, A011260 (with initial term 1)."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[If[n==1,2,EulerPhi[2^n-1]/n],{n,1,50}] (* _Vladimir Joseph Stephan Orlovsky_, Jan 24 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=if(n==1,2,eulerphi(2^n-1)/n) \\\\ Hauke Worpel (thebigh(AT)outgun.com), Jun 10 2008"}
|>,
 "FormerIDs" -> {"#37", "Feb", "02", "2026", "05:35:02"},
 "CrossReferenceIDs" -> {"A011260", "A058947"},
 "FormattedWLCode" -> {"{2, 1, 2, 2, 6, 6, 18, 16, 48, 60, 176, 144, 630, 756, 1800, 2048, 7710, 7776, 27594, 24000, 84672, 120032, 356960, 276480, 1296000, 1719900, 4202496, 4741632, 18407808, 17820000, 69273666, 67108864, 211016256, 336849900, 929275200, 725594112, 3697909056, 4822382628, 11928047040, 11842560000, 53630700752, 57802864896, 204064589160, 200778006528, 634404960000, 998132265920, 2992477516800, 2283043553280, 11398311767808, 13122000000000}"},
 "PureFunction" -> "Function[n, If[n == 1, 2, EulerPhi[2^n - 1]/n]]"
|>