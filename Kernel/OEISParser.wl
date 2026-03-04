(* ::Package:: *)
(* OEIS .seq file parser *)

BeginPackage["OEIS`OEISParser`"];

ParseOEISSeqFile::usage = "ParseOEISSeqFile[file] parses an OEIS .seq file and returns a structured Association.";
ParseOEISSeqLine::usage = "ParseOEISSeqLine[line] parses a single OEIS internal format line into {tag, id, content}.";
ClassifyWolframCode::usage = "ClassifyWolframCode[codeString] classifies a Wolfram Language code string by its format type.";
ParseFormattedWLCode::usage = "ParseFormattedWLCode[codeStrings] takes a list of raw MathematicaCode strings and returns <|class -> {HoldForm[...], ...}, ...|>.";
CleanCodeString::usage = "CleanCodeString[code] strips author comments and trailing semicolons from an OEIS Mathematica code string.";

Begin["`Private`"];

(* ===== Line-level parser ===== *)

(* Each line has the form: %x Annnnnn content *)
ParseOEISSeqLine[line_String] :=
  With[{m = StringCases[line, 
    RegularExpression["^%(\\w)\\s+(A\\d+)\\s*(.*)$"] :> {"$1", "$2", "$3"}]},
    If[m === {}, None, First[m]]
  ];

(* ===== File-level parser ===== *)

ParseOEISSeqFile[file_String] :=
  Module[{lines, parsed, id, grouped, result},
    lines = Import[file, "Lines"];
    parsed = DeleteCases[ParseOEISSeqLine /@ lines, None];
    If[parsed === {}, Return[$Failed]];
    
    (* Extract the A-number from the first line *)
    id = parsed[[1, 2]];
    
    (* Group by tag *)
    grouped = GroupBy[parsed, First -> (Last /* StringTrim)];
    
    (* Build the result association *)
    result = <|
      "ID" -> id,
      "Sequence" -> parseSequence[Lookup[grouped, "S", {}], Lookup[grouped, "T", {}], Lookup[grouped, "U", {}]],
      "Name" -> parseScalar[Lookup[grouped, "N", {}]],
      "Comments" -> Lookup[grouped, "C", {}],
      "References" -> Lookup[grouped, "D", {}],
      "Links" -> Lookup[grouped, "H", {}],
      "Formulae" -> Lookup[grouped, "F", {}],
      "Examples" -> Lookup[grouped, "e", {}],
      "CrossReferences" -> Lookup[grouped, "Y", {}],
      "Keywords" -> parseKeywords[Lookup[grouped, "K", {}]],
      "Offset" -> parseOffset[Lookup[grouped, "O", {}]],
      "Author" -> parseScalar[Lookup[grouped, "A", {}]],
      "Extensions" -> Lookup[grouped, "E", {}],
      "MathematicaCode" -> Lookup[grouped, "t", {}],
      "MapleCode" -> Lookup[grouped, "p", {}],
      "OtherCode" -> parseOtherCode[Lookup[grouped, "o", {}]],
      "FormerIDs" -> parseFormerIDs[Lookup[grouped, "I", {}]]
    |>;
    
    (* Add cross-reference A-numbers *)
    result["CrossReferenceIDs"] = extractANumbers[result["CrossReferences"]];
    
    result
  ];

(* ===== Helper parsers ===== *)

(* Sequence values: combine S, T, U lines and parse to integers *)
parseSequence[sLines_, tLines_, uLines_] :=
  Module[{combined, str},
    combined = StringJoin[Riffle[Join[sLines, tLines, uLines], ","]];
    str = StringReplace[combined, {Whitespace -> "", ",," -> ","}];
    str = StringTrim[str, ","];
    If[str === "", {},
      Quiet[ToExpression /@ StringSplit[str, ","], {ToExpression::notstrbox}]
    ]
  ];

(* Scalar field: first (and usually only) non-empty line *)
parseScalar[lines_List] :=
  If[lines === {}, Missing["NotAvailable"], StringJoin[Riffle[lines, " "]]];

(* Keywords: split on commas *)
parseKeywords[lines_List] :=
  If[lines === {}, {},
    StringTrim /@ StringSplit[StringJoin[lines], ","]
  ];

(* Offset: "a,b" -> {a, b} *)
parseOffset[lines_List] :=
  Module[{str, parts},
    If[lines === {}, Return[{0, 1}]];
    str = StringJoin[lines];
    parts = StringSplit[str, ","];
    Quiet[ToExpression /@ Take[parts, UpTo[2]], {ToExpression::notstrbox}]
  ];

(* Former IDs from %I line *)
parseFormerIDs[lines_List] :=
  If[lines === {}, {},
    DeleteCases[StringTrim /@ StringSplit[StringJoin[lines], {" ", ","}], s_String /; StringMatchQ[s, "A" ~~ DigitCharacter ..] || s === ""]
  ];

(* Other code: group by language tag *)
(* Lines look like: "(PARI) code..." or continuation lines *)
(* Language names must start with uppercase letter and be alpha-only *)
parseOtherCode[lines_List] :=
  Module[{result = <||>, currentLang = "Unknown", buffer = {}},
    Do[
      With[{m = StringCases[line, RegularExpression["^\\(([A-Z][A-Za-z#+.]*(?:\\s[A-Za-z]+)*)\\)\\s*(.*)$"] :> {"$1", "$2"}]},
        If[m =!= {},
          (* New language block *)
          If[buffer =!= {},
            result[currentLang] = Append[Lookup[result, currentLang, {}], StringRiffle[buffer, "\n"]];
          ];
          currentLang = m[[1, 1]];
          buffer = If[m[[1, 2]] === "", {}, {m[[1, 2]]}];
          ,
          (* Continuation of current block *)
          AppendTo[buffer, line];
        ]
      ],
      {line, lines}
    ];
    (* Flush last block *)
    If[buffer =!= {},
      result[currentLang] = Append[Lookup[result, currentLang, {}], StringRiffle[buffer, "\n"]];
    ];
    result
  ];

(* Extract A-numbers from cross-reference lines *)
extractANumbers[lines_List] :=
  Union[Flatten[StringCases[#, RegularExpression["A\\d{6,7}"] :> "$0"] & /@ lines]];

(* ===== Code string cleaning ===== *)

CleanCodeString[code_String] :=
  Module[{c = code},
    (* Remove author/date comments like (* _Name_, Date *) *)
    c = StringReplace[c, RegularExpression["\\(\\*\\s*_[^*]*\\*\\)"] -> ""];
    (* Remove generic trailing comments *)
    c = StringReplace[c, RegularExpression["\\(\\*[^)]*\\*\\)\\s*$"] -> ""];
    c = StringTrim[c];
    (* Remove trailing semicolon *)
    c = StringReplace[c, RegularExpression[";\\s*$"] -> ""];
    StringTrim[c]
  ];

(* ===== Wolfram Language code classification ===== *)

(* String-based classification (legacy, still useful for quick stats) *)
ClassifyWolframCode[code_String] :=
  Which[
    StringContainsQ[code, "LinearRecurrence"], "LinearRecurrence",
    StringContainsQ[code, "RecurrenceTable"], "RecurrenceTable",
    StringContainsQ[code, "Table[" | "Table @"], "Table",
    StringContainsQ[code, "CoefficientList" | "Series[" | "SeriesCoefficient"], "GeneratingFunction",
    StringContainsQ[code, "a[n_]" | "a[n_]:=" | "a[0]" | "a[1]"], "DownValues",
    StringContainsQ[code, "Function[" | "#" ~~ ___ ~~ "&"], "PureFunction",
    True, "Other"
  ];

(* Held-expression classification: pattern match on the head of a parsed expression *)
classifyHeld[HoldForm[Table[__]]] := "Table";
classifyHeld[HoldForm[LinearRecurrence[__]]] := "LinearRecurrence";
classifyHeld[HoldForm[RecurrenceTable[__]]] := "RecurrenceTable";
classifyHeld[HoldForm[CoefficientList[__]]] := "GeneratingFunction";
classifyHeld[HoldForm[SeriesCoefficient[__]]] := "GeneratingFunction";
classifyHeld[HoldForm[Function[__]]] := "PureFunction";
classifyHeld[HoldForm[CompoundExpression[___, Table[__]]]] := "Table";
classifyHeld[HoldForm[CompoundExpression[___, LinearRecurrence[__]]]] := "LinearRecurrence";
classifyHeld[HoldForm[Set[_, _]]] := "DownValues";
classifyHeld[HoldForm[SetDelayed[_, _]]] := "DownValues";
classifyHeld[HoldForm[CompoundExpression[___, Set[_, _] | SetDelayed[_, _], ___]]] := "DownValues";
(* Fallback: use string-based classification on the original code *)
classifyHeld[_] := None;

(* ===== ParseFormattedWLCode ===== *)

ParseFormattedWLCode[codeStrings_List] :=
  Module[{entries, grouped},
    entries = parseOneCodeBlock /@ codeStrings;
    (* Group by class *)
    grouped = GroupBy[entries, First -> Last];
    (* Convert to Association with sorted keys *)
    KeySort[grouped]
  ];

ParseFormattedWLCode[{}] := <||>;
ParseFormattedWLCode[_] := <||>;

(* Parse a single raw code string into {class, HoldForm[expr] | raw string} *)
parseOneCodeBlock[raw_String] :=
  Module[{clean, held, class},
    clean = CleanCodeString[raw];
    If[clean === "", Return[{"Unparseable", raw}]];
    
    (* Try to parse as HoldForm *)
    held = Quiet[ToExpression[clean, InputForm, HoldForm]];
    
    If[MatchQ[held, _HoldForm],
      (* Successfully parsed — classify by pattern *)
      class = classifyHeld[held];
      If[class === None,
        (* Pattern match failed, fall back to string classification *)
        class = ClassifyWolframCode[clean];
      ];
      {class, held},
      (* Parse failed — store as raw string *)
      {"Unparseable", raw}
    ]
  ];

End[];
EndPackage[];
