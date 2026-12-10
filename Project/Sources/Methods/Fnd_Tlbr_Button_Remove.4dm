//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Remove (buttonName)

// Call this method to remove the button with the specified name from the toolbar.

// Access: Shared

// Parameters: 
//   $buttonName_t : Text : The name of the button to remove

// Returns: Nothing

// Created by Dave Batton on Jan 6, 2005
// Toolbar Component - © mitchenall.com 2002
// Modified by Dave Batton on May 10, 2005
//   Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($buttonName_t : Text)

var $buttonNumber_i : Integer

Fnd_Tlbr_Init

$buttonNumber_i:=Fnd_Tlbr_Object_GetNumber($buttonName_t)

If ($buttonNumber_i>0)
	// We normally keep the arrays set to the max number of elements,
	//   so we must shift the existing elements, rather than delete them.
	For ($buttonNumber_i; $buttonNumber_i; (Fnd.Tlbr.UsedObjects_i-1))
		Fnd.Tlbr.Names_c[$buttonNumber_i-1]:=Fnd.Tlbr.Names_c[$buttonNumber_i]
		Fnd.Tlbr.Labels_c[$buttonNumber_i-1]:=Fnd.Tlbr.Labels_c[$buttonNumber_i]
		Fnd.Tlbr.IconNames_c[$buttonNumber_i-1]:=Fnd.Tlbr.IconNames_c[$buttonNumber_i]
		Fnd.Tlbr.IconSets_c[$buttonNumber_i-1]:=Fnd.Tlbr.IconSets_c[$buttonNumber_i]
		Fnd.Tlbr.Types_c[$buttonNumber_i-1]:=Fnd.Tlbr.Types_c[$buttonNumber_i]
		Fnd.Tlbr.Enabled_c[$buttonNumber_i-1]:=Fnd.Tlbr.Enabled_c[$buttonNumber_i]
		Fnd.Tlbr.Methods_c[$buttonNumber_i-1]:=Fnd.Tlbr.Methods_c[$buttonNumber_i]
		Fnd.Tlbr.Shortcuts_c[$buttonNumber_i-1]:=Fnd.Tlbr.Shortcuts_c[$buttonNumber_i]
	End for 
	
	Fnd.Tlbr.UsedObjects_i:=Fnd.Tlbr.UsedObjects_i-1
	Fnd.Tlbr.ButtonsAreValid_b:=False
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Button name not found: "+$buttonName_t)
End if 