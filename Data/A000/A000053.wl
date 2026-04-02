<|
 "ID" -> "A000053",
 "FormerIDs" -> {},
 "Revision" -> 45,
 "LastModified" -> "Apr 15 2025 12:59:34",
 "Sequence" -> {14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110, 116, 125, 137, 145, 157, 168, 181, 191, 207, 215, 225, 231, 238, 242},
 "Name" -> "Local stops on New York City 1 Train (Broadway-7 Avenue Local) subway.",
 "Comments" -> {"These are the numbered stops for the #1 train, as of February 2000."},
 "References" -> {"John L. Casti, Reality Rules: Picturing the World in Mathematics, Wiley, 1992, Volume 2, page 112, exercise 2.", "James Gleick, Faster, Vintage Books, NY, 2000 (see pp. 259-261).", "Metropolitan Transportation Authority, \"The [Subway] Map,\" 2007."},
 "Links" -> {"James Gleick, <a href=\"http://www.nytimes.com/1987/01/27/science/in-a-random-world-he-collects-patterns.html\">In a 'random world', he collects patterns</a>, New York Times, Tuesday, Jan 27 1987, front page of Science Tuesday section.", "Metropolitan Transportation Authority, <a href=\"http://web.mta.info/nyct/service/oneline.htm\">Map, schedule, etc.</a>", "Yaohui Zhu, Kaiming Sun, Zhengdong Luo, and Lingfeng Wang, <a href=\"https://doi.org/10.1609/aaai.v39i2.32162\">Progressive Self-Learning for Domain Adaptation on Symbolic Regression of Integer Sequences</a>, Proc. 39th AAAI Conf. Artif. Intel. (2025) Vol. 39, No. 1, 1692-1699. See p. 1696."},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000054, A001049, A007826, A011554, A208359, A208360.", "A051419 is essentially the same, but has a(5) = 33 instead of 34."},
 "Keywords" -> {"nonn", "fini", "full"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Line number updated from #9 to IRT #1 by _Lee A. Newberg_, Sep 09 2010"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000054", "A001049", "A007826", "A011554", "A051419", "A208359", "A208360"},
 "FormattedWLCode" -> <|
 
|>,
 "PureFunction" -> Function[n, {14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[n]]],
 "LLMComment" -> "Finite sequence listing the numbered street stops on NYC's 1 Train (Broadway-7 Ave Local); implemented as a direct lookup table.",
 "SequenceClassification" -> "Other",
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 29,
 "Errors" -> {"a(16) expected 116 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[16]]'}", "a(17) expected 125 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[17]]'}", "a(18) expected 137 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[18]]'}", "a(19) expected 145 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[19]]'}", "a(20) expected 157 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[20]]'}", "a(21) expected 168 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[21]]'}", "a(22) expected 181 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[22]]'}", "a(23) expected 191 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[23]]'}", "a(24) expected 207 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[24]]'}", "a(25) expected 215 got {'__type': 'Part', 'value': '{14, 18, 23, 28, 34, 42, 50, 59, 66, 72, 79, 86, 96, 103, 110}[[25]]'}"}
|>]
|>