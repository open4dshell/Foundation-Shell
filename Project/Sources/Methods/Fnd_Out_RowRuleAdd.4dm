//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_RowRuleAdd ($inFormula_t : Text {; $inPosition_i : Integer}) --> $status_o : Object

// Adds a row-style rule to the layout in force, or changes the condition of
//   one, from a condition written the
//   way EDIT FORMULA hands it back ("[Products]ListPrice>500"). The condition
//   is translated (Fnd_Out_FormulaToOrda) and, when the list has a row to try
//   it on, must give True or False. A new rule is bold and ends the list of
//   rules; with $inPosition_i the rule there keeps its style and place and
//   takes the new condition. The layout is marked edited and saved. Must run in the list
//   window's own process with the Fnd_Out form current.

// Access: Private

// Parameters:
//   $inFormula_t : Text : The condition, with [Table]Field references
//   $inPosition_i : Integer : 1-based position of the rule to change (optional,
//               default: add a new rule)

// Returns:
//   $status_o : Object : success (Boolean), error (Text - fit to show the
//               user, empty on success). On success the rule's position
//               is offered to the palette to select.

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

#DECLARE($inFormula_t : Text; $inPosition_i : Integer)->$status_o : Object

var $savedState_o; $entity_o : Object
var $type_i; $position_i : Integer

$status_o:=Fnd_Out_FormulaToOrda($inFormula_t; Fnd.out.currentTable)

If ($status_o.success)

	// Tried on the first row; with no row there is nothing to try it on
	$entity_o:=Form.listData.first()
	$type_i:=Fnd_Grid_FormulaType($status_o.formula; $entity_o)

	If ($entity_o#Null) && ($type_i#Is boolean)
		$status_o.success:=False
		$status_o.error:="A row style condition must be true or false for each row. This one gives another kind of value."
	End if

End if

If ($status_o.success)

	$savedState_o:=Fnd_Out_ViewOptionsLoad()
	If (Num($inPosition_i)>=1) && (Num($inPosition_i)<=$savedState_o.rowStyle.length)
		$savedState_o.rowStyle[$inPosition_i-1].condition:=$status_o.formula
		$savedState_o.rowStyle[$inPosition_i-1].conditionSource:=$inFormula_t
		$position_i:=$inPosition_i
	Else
		$savedState_o.rowStyle.push(New object("condition"; $status_o.formula; "conditionSource"; $inFormula_t; "style"; New object("fontWeight"; "bold")))
		$position_i:=$savedState_o.rowStyle.length
	End if
	$savedState_o.edited:=True
	Fnd_Out_ViewOptionsSave($savedState_o)

	Fnd.out.rowRuleSelect:=$position_i  // Read once by Fnd_Out_ViewOptionsState

End if
