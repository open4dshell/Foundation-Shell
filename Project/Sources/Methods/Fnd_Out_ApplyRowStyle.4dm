//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ApplyRowStyle

// Sets the list's row-style (meta) expression on the live output listbox
//   ("Fnd_Out_ListBox"). Must run in the list window's own process with the
//   Fnd_Out form current.
//   The layout in force wins: its rowStyle rules (condition/style pairs, the
//   first matching rule styles the row) are compiled into one expression.
//   Without rules, the host's Fnd_Hook_Out_RowStyle is used when the host
//   defines it. Otherwise the expression is cleared.
//   A rule's condition is written in terms of This, the row's entity, and a
//   style holds any of fontWeight, fontStyle, textDecoration, stroke, fill.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

#DECLARE()

var $rowStyle_c : Collection
var $rule_o; $style_o; $state_o : Object
var $expression_t; $styleLiteral_t; $key_t; $value_t; $currentOnErrMethod_t; $listBoxName_t : Text
var $index_i : Integer
var $formula_o : 4D.Function

$listBoxName_t:="Fnd_Out_ListBox"
$state_o:=Fnd_Out_ViewOptionsLoad()
$rowStyle_c:=$state_o.rowStyle
$expression_t:=""

If ($rowStyle_c#Null)

	// Nested from the last rule inwards, so the first rule is tested first
	$expression_t:="New object()"

	For ($index_i; $rowStyle_c.length-1; 0; -1)

		$rule_o:=$rowStyle_c[$index_i]

		If (Value type($rule_o.condition)=Is text) && (Value type($rule_o.style)=Is object)

			$styleLiteral_t:="New object("
			$style_o:=$rule_o.style

			For each ($key_t; New collection("fontWeight"; "fontStyle"; "textDecoration"; "stroke"; "fill"))

				If ($style_o[$key_t]#Null)

					If (Value type($style_o[$key_t])=Is real)
						$value_t:=String($style_o[$key_t])
					Else
						$value_t:="\""+Replace string(Replace string(String($style_o[$key_t]); "\\"; "\\\\"); "\""; "\\\"")+"\""
					End if

					If ($styleLiteral_t#"New object(")
						$styleLiteral_t:=$styleLiteral_t+"; "
					End if
					$styleLiteral_t:=$styleLiteral_t+"\""+$key_t+"\"; "+$value_t

				End if

			End for each

			$expression_t:="Choose(("+$rule_o.condition+"); "+$styleLiteral_t+"); "+$expression_t+")"

		End if

	End for

	If ($expression_t="New object()")
		$expression_t:=""
	End if

End if

$formula_o:=Null

If ($expression_t#"")

	// The one statement that may raise: a rule the user wrote may not compile
	$currentOnErrMethod_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$formula_o:=Formula from string($expression_t)
	ON ERR CALL($currentOnErrMethod_t)

End if

Case of

	: ($formula_o#Null)
		Form.fndRowMeta:=$formula_o
		LISTBOX SET PROPERTY(*; $listBoxName_t; lk meta expression; "Form.fndRowMeta.call(This)")

	: (Fnd_Shell_DoesMethodExist("Fnd_Hook_Out_RowStyle")=1)
		LISTBOX SET PROPERTY(*; $listBoxName_t; lk meta expression; "Fnd_Hook_Out_RowStyle")

	Else
		LISTBOX SET PROPERTY(*; $listBoxName_t; lk meta expression; "")

End case
