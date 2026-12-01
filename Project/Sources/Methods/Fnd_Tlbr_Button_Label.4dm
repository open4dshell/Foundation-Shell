//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Label (button name{; label}) --> Text

// Returns the label for the button with the specified name.
// If a label is passed, this method first sets the button label.

// Access: Shared

// Parameters: 
//   $objectName_t : Text : The button name
//   $label_t : Text : The new button label (optional)

// Returns: 
//   $0 : Text : The button label

// Created by Mark Mitchenall on 11/2/02
// Toolbar Component - © mitchenall.com 2002
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------
#DECLARE($objectName_t : Text; $label_t : Text) : Text

var $objectNumber_i : Integer

If (Count parameters>=2)
	$label_t:=$label_t
End if 

Fnd_Tlbr_Init

$objectNumber_i:=Fnd_Tlbr_Object_GetNumber($objectName_t)

If ($objectNumber_i>0)
	If (Count parameters>=2)
		// Only change the button text and invalidate the toolbar if the button text
		//   has actually changed.
		If (Fnd.Tlbr.Labels_c[$objectNumber_i-1]#$label_t)
			Fnd.Tlbr.Labels_c[$objectNumber_i-1]:=$label_t
			Fnd.Tlbr.ButtonsAreValid_b:=False
		End if 
	End if 
	
	$label_t:=Fnd.Tlbr.Labels_c[$objectNumber_i-1]
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Button name not found: "+$objectName_t)
End if 

return $label_t