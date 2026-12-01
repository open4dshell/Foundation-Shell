//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorWindow (object name)

// Applies the four window rectangle fields to the selected row, after
//   checking Left is not greater than Right and Top is not greater than
//   Bottom. A window that failed that check could not be opened at the size
//   it asks for.

// A field that fails the check is reverted by rereading the row, which still
//   holds what was there before, and the caret is sent back to the field that
//   was being edited.

// Access: Private

// Parameters:
//   $objectName_t : Text : The name of the field just edited

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-26
// ----------------------------------------------------

#DECLARE($objectName_t : Text)

var $row_o : Object
var $complaint_t : Text
var $left_i; $top_i; $right_i; $bottom_i : Integer

$row_o:=Form.currentPreference

If ($row_o#Null)

	$left_i:=Num(Form.windowLeft)
	$top_i:=Num(Form.windowTop)
	$right_i:=Num(Form.windowRight)
	$bottom_i:=Num(Form.windowBottom)

	$complaint_t:=""

	Case of

		: ($left_i>$right_i)
			$complaint_t:="The Left coordinate is greater than the Right coordinate"

		: ($top_i>$bottom_i)
			$complaint_t:="The Top coordinate is greater than the Bottom coordinate"

	End case

	If ($complaint_t="")
		Form.editValue:=String($left_i)+", "+String($top_i)+", "+String($right_i)+", "+String($bottom_i)
		Fnd_Pref_EditorApply

	Else
		Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
		Fnd_Wnd_Type(Movable form dialog box)
		Fnd_Dlg_SetText("Window Coordinates Incorrect"; $complaint_t)
		Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
		Fnd_Dlg_SetButtons("*")
		Fnd_Dlg_Display

		// The row was never written, so rereading it puts all four fields back
		//   to what they held before this edit.
		Fnd_Pref_EditorSelect
		GOTO OBJECT(*; $objectName_t)

	End if

End if