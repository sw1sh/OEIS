<|
 "ID" -> "A000054",
 "FormerIDs" -> {},
 "Revision" -> 29,
 "LastModified" -> "Nov 10 2025 10:59:20",
 "Sequence" -> {4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125, 135, 145, 155, 163, 168, 175, 181, 190, 200, 207},
 "Name" -> "Local stops on New York City A line subway.",
 "Comments" -> {"These are the numbered stops for the A train, as of February 2000.", "The Dyckman Street station used to be called Dyckman Street--200th Street, though there was never a 200th Street. - _Charles R Greathouse IV_, Nov 26 2018"},
 "References" -> {"Zvi Artstein, \"Mathematics and the real world\" [Hebrew], English translation published by Prometheus, 2014. This sequence appears on the cover of the Hebrew edition."},
 "Links" -> {"Brady Haran and N. J. A. Sloane, <a href=\"https://www.youtube.com/watch?v=ydn7s9-3GRc\">Subway Numbers (extra bit)</a> (2018), Numberphile video", "Metropolitan Transportation Authority, <a href=\"http://web.mta.info/nyct/service/aline.htm\">Map, schedule, etc.</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000053, A001049, A007826, A011554, A208359, A208360."},
 "Keywords" -> {"nonn", "fini", "full"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000053", "A001049", "A007826", "A011554", "A208359", "A208360"},
 "FormattedWLCode" -> <|
 
|>,
 "LLMComment" -> "Returns the numbered local stops on the NYC A line subway (as of February 2000); implemented as a direct lookup table.",
 "SequenceClassification" -> "Other",
 "PureFunction" -> Function[n, {4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[n]]],
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 25,
 "Errors" -> {"a(16) expected 135 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[16]]'}", "a(17) expected 145 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[17]]'}", "a(18) expected 155 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[18]]'}", "a(19) expected 163 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[19]]'}", "a(20) expected 168 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[20]]'}", "a(21) expected 175 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[21]]'}", "a(22) expected 181 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[22]]'}", "a(23) expected 190 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[23]]'}", "a(24) expected 200 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[24]]'}", "a(25) expected 207 got {'__type': 'Part', 'value': '{4, 14, 23, 34, 42, 50, 59, 72, 81, 86, 96, 103, 110, 116, 125}[[25]]'}"}
|>]
|>