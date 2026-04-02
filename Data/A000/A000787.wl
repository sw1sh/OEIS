<|
 "ID" -> "A000787",
 "FormerIDs" -> {"M4480", "N1897"},
 "Revision" -> 49,
 "LastModified" -> "Feb 05 2026 09:06:57",
 "Sequence" -> {0, 1, 8, 11, 69, 88, 96, 101, 111, 181, 609, 619, 689, 808, 818, 888, 906, 916, 986, 1001, 1111, 1691, 1881, 1961, 6009, 6119, 6699, 6889, 6969, 8008, 8118, 8698, 8888, 8968, 9006, 9116, 9696, 9886, 9966, 10001, 10101, 10801, 11011, 11111, 11811, 16091, 16191},
 "Name" -> "Strobogrammatic numbers: the same upside down.",
 "Comments" -> {"Strobogrammatic numbers are a kind of ambigrams that retain the same meaning when viewed upside down. - _Daniel Mondot_, Sep 27 2016", "\"Upside down\" here means rotated by 180 degrees (i.e., central symmetry), NOT \"vertically flipped\" (symmetry w.r.t. horizontal line, which are in A045574). - _M. F. Hasler_, May 04 2012"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Michael S. Branicky, <a href=\"/A000787/b000787.txt\">Table of n, a(n) for n = 1..10000</a> (terms 1..1000 from T. D. Noe)", "J. M. Howell, <a href=\"https://www.jstor.org/stable/2688504\">Strobogrammatic years</a>, Math. Mag., 34 (1961), p. 182 and 184.", "N. J. A. Sloane, <a href=\"https://arxiv.org/abs/2301.03149\">\"A Handbook of Integer Sequences\" Fifty Years Later</a>, arXiv:2301.03149 [math.NT], 2023, p. 5."},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A007597 (Primes in this sequence), A057770.", "Cf. A018846, A111065, A169731 (other versions).", "Subsequence of A045574. - _M. F. Hasler_, May 04 2012"},
 "Keywords" -> {"base", "nonn", "easy"},
 "Offset" -> {1, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Robert G. Wilson v_, Oct 11 2005"},
 "MathematicaCode" -> {"fQ[n_] := Block[{s = {0, 1, 6, 8, 9}, id = IntegerDigits[n]}, If[ Union[ Join[s, id]] == s && (id /. {6 -> 9, 9 -> 6}) == Reverse[id], True, False]]; Select[ Range[0, 16190], fQ[ # ] &] (* _Robert G. Wilson v_, Oct 11 2005 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Python" -> {"from itertools import count, islice, product\ndef ud(s): return s[::-1].translate({ord('6'):ord('9'), ord('9'):ord('6')})\ndef agen():\nyield from [0, 1, 8]\nfor d in count(2):\nfor start in \"1689\":\nfor rest in product(\"01689\", repeat=d//2-1):\nleft = start + \"\".join(rest)\nright = ud(left)\nfor mid in [[\"\"], [\"0\", \"1\", \"8\"]][d%2]:\nyield int(left + mid + right)\nprint(list(islice(agen(), 47))) # _Michael S. Branicky_, Mar 29 2022"}
|>,
 "CrossReferenceIDs" -> {"A007597", "A018846", "A045574", "A057770", "A111065", "A169731"},
 "LLMComment" -> "Strobogrammatic numbers look the same when rotated 180 degrees; no simple closed form exists, so enumeration via digit checking is required.",
 "SequenceClassification" -> "Combinatorial"
|>