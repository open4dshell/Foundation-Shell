//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_FilterMethod

// The object method of the filter panel's objects in the list's subform, Fnd_Incl_List:
//   the operator button, the text, number and date fields, and the close glyph.

// Text filters as it is typed. A number or a date applies on Return or Enter, or when
//   the field is left after a change. Choosing an operator applies it at once.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

var $name_t; $list_t; $chosen_t; $operator_t : Text
var $event_i; $key_i; $left_i; $top_i; $right_i; $bottom_i : Integer
var $menu_t : Text
var $state_o; $filter_o : Object
var $apply_b : Boolean

$name_t:=OBJECT Get name(Object current)
$event_i:=Form event code

$list_t:=String(Form.list)  // In the list's subform, Form is the list's state
$state_o:=Fnd_Incl_List($list_t)
If ($state_o#Null)
	$filter_o:=$state_o.filter
End if

If ($filter_o#Null)
	Case of
		: ($name_t="Filter_Close")
			Fnd_Incl_FilterHide($list_t)

		: ($name_t="Filter_Op")
			$menu_t:=Create menu
			For each ($operator_t; Fnd_Incl_FilterOperators($filter_o.type))
				APPEND MENU ITEM($menu_t; Fnd_Incl_FilterLabel($operator_t))
				SET MENU ITEM PARAMETER($menu_t; -1; $operator_t)
			End for each
			OBJECT GET COORDINATES(*; $name_t; $left_i; $top_i; $right_i; $bottom_i)
			$chosen_t:=Dynamic pop up menu($menu_t; $filter_o.operator; $left_i; $bottom_i)
			RELEASE MENU($menu_t)

			If ($chosen_t#"")
				$filter_o.operator:=$chosen_t
				OBJECT SET TITLE(*; $name_t; Fnd_Incl_FilterLabel($chosen_t)+" ▾")
				$apply_b:=True
			End if

		: ($event_i=On Before Keystroke)
			// Return and Enter apply the filter here; the form must not take them as Save
			// By code: text comparison takes control characters as equal, so Backspace would
			//   pass for Return
			$key_i:=Character code(Keystroke)
			If (($key_i=Carriage return) | ($key_i=Enter))
				FILTER KEYSTROKE("")
				Case of
					: ($name_t="Filter_Num")
						$filter_o.value:=Num(Get edited text)
						$apply_b:=True
					: ($name_t="Filter_Date")
						$filter_o.value:=Date(Get edited text)
						$apply_b:=True
				End case
			End if

		: ($name_t="Filter_Text")  // On After Edit
			$filter_o.value:=Get edited text
			$apply_b:=True

		Else  // The number or date field, On Data Change
			$filter_o.value:=OBJECT Get value($name_t)
			$apply_b:=True
	End case

	If ($apply_b)
		Fnd_Incl_Load($list_t)
	End if
End if
