<|
 "PureFunction" -> Function[n, SortBy[Range[0, Max[n, 10]], StringDelete[IntegerName[#1, "Words"], {" ", "-", ","}] & ][[n]]],
 "LLMComment" -> "Returns the n-th integer when natural numbers are sorted alphabetically by their English names.",
 "SequenceClassification" -> "Other"
|>