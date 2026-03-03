(* ::Package:: *)
(* OEIS .seq file parser *)

BeginPackage["OEIS`OEISParser`"];

ParseOEISSeqFile::usage = "ParseOEISSeqFile[file] parses an OEIS .seq file and returns a structured Association.";
ParseOEISSeqLine::usage = "ParseOEISSeqLine[line] parses a single OEIS internal format line into {tag, id, content}.";
ClassifyWolframCode::usage = "ClassifyWolframCode[codeString] classifies a Wolfram Language code string by its format type.";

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

(* ===== Wolfram Language code classification ===== *)

ClassifyWolframCode[code_String] :=
  Which[
    StringContainsQ[code, "LinearRecurrence"], "LinearRecurrence",
    StringContainsQ[code, "RecurrenceTable"], "RecurrenceTable",
    StringContainsQ[code, "Table[" | "Table @"], "Table",
    StringContainsQ[code, "CoefficientList" | "Series[" | "SeriesCoefficient"], "GeneratingFunction",
    StringContainsQ[code, "a[n_]" | "a[n_]:=" | "a[0]" | "a[1]"], "Memoized",
    StringContainsQ[code, "Function[" | "#" ~~ ___ ~~ "&"], "PureFunction",
    True, "Other"
  ];

End[];
EndPackage[];
