(* OEIS Dashboard WL helper functions *)
(* Loaded once at kernel startup *)

(* Format and save an association to a .wl file with pretty-printing *)
oeisDashboardFormatAndSave[d_Association, path_String] := Module[{str, nl},
  nl = FromCharacterCode[10];
  str = ToString[d, InputForm];
  (* Add newline after opening <| *)
  str = StringReplace[str, "<|" -> "<|" <> nl <> " "];
  (* Add newline before closing |> *)
  str = StringReplace[str, "|>" -> nl <> "|>"];
  (* Split at every top-level Association key: ", "Key" -> " *)
  str = StringReplace[str, 
    RegularExpression[",\\s*(\"[A-Z]\\w*\"\\s*->)"] :> "," <> nl <> " $1"
  ];
  Export[path, str, "Text"];
  "OK"
];

(* Deep-convert any WL expression to a JSON-exportable value *)
(* Handles: Missing, Function, HoldForm, nested Associations, Lists *)
toJSON[expr_Missing] := Null;
toJSON[expr_Function] := ToString[expr, InputForm];
toJSON[HoldForm[expr_]] := ToString[expr, InputForm];
toJSON[expr_Association] := Map[toJSON, expr];
toJSON[expr_List] := toJSON /@ expr;
toJSON[expr_String] := expr;
toJSON[expr_Integer] := expr;
toJSON[expr_Real] := expr;
toJSON[True] := True;
toJSON[False] := False;
toJSON[Null] := Null;
toJSON[expr_Rule] := <|ToString[First[expr]] -> toJSON[Last[expr]]|>;
toJSON[_Success] := "pass";
toJSON[_Failure] := "fail";
toJSON[$Aborted] := "timeout";
toJSON[expr_] := ToString[expr, InputForm];

(* Load a sequence file and return as JSON string — single kernel call *)
oeisDashboardToJSON[path_String] := Module[{d, result},
  d = Quiet[Get[path]];
  If[!AssociationQ[d], Return["$Failed"]];
  result = toJSON[d];
  ExportString[result, "JSON", "Compact" -> True]
];
