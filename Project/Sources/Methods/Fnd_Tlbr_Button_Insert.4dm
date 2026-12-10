//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Insert (beforeButton; name; buttonText; iconName; method{; keystroke{; iconSet}})

// Inserts a new button to the toolbar.

// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: 
//   $beforeButton_t : Text : The button in the position to insert the new button
//   $buttonName_t : Text : A unique name for the button object
//   $buttonLabel_t : Text : The button label
//   $iconName_t : Text : A Picture Library name for the icon
//   $method_t : Text : The method to run when clicked
//   $shortcut_t : Text : The Command/Ctrl keyboard equivalent (optional)
//   $iconSet_t : Text : On the modern toolbar, the icon set for this button only: Fnd_Tlbr_IconsClassic,
//     Fnd_Tlbr_IconsLucide or Fnd_Tlbr_IconsPhosphor (optional, default the one Fnd_Tlbr_Appearance sets)

// Returns:
//   Nothing

// Created by Rob Laveaux on December 24 2005
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-11 - optional icon set for the button
// ----------------------------------------------------

#DECLARE($beforeButton_t : Text; $buttonName_t : Text; $buttonLabel_t : Text; $iconName_t : Text; $method_t : Text; $shortcut_t : Text; $iconSet_t : Text)

var $objectNumber_i; $index_i : Integer

If (Count parameters<6)
	$shortcut_t:=""
End if 

Fnd_Tlbr_Init

// Find the index of the button
$objectNumber_i:=(Fnd.Tlbr.Names_c.indexOf($beforeButton_t)+1)  // 1-based, as the object names; 0 when not found
If ($objectNumber_i=0)
	// If not found, we insert at the end
	$objectNumber_i:=Fnd.Tlbr.UsedObjects_i+1
End if 

If (Fnd.Tlbr.UsedObjects_i<Storage.Fnd.Tlbr.maxObjects)
	
	// Shift the existing buttons to the back to make room for the new button
	For ($index_i; Fnd.Tlbr.UsedObjects_i; $objectNumber_i; -1)
		Fnd.Tlbr.Names_c[$index_i]:=Fnd.Tlbr.Names_c[$index_i-1]
		Fnd.Tlbr.Labels_c[$index_i]:=Fnd.Tlbr.Labels_c[$index_i-1]
		Fnd.Tlbr.IconNames_c[$index_i]:=Fnd.Tlbr.IconNames_c[$index_i-1]
		Fnd.Tlbr.IconSets_c[$index_i]:=Fnd.Tlbr.IconSets_c[$index_i-1]
		Fnd.Tlbr.Types_c[$index_i]:=Fnd.Tlbr.Types_c[$index_i-1]
		Fnd.Tlbr.Enabled_c[$index_i]:=Fnd.Tlbr.Enabled_c[$index_i-1]
		Fnd.Tlbr.Methods_c[$index_i]:=Fnd.Tlbr.Methods_c[$index_i-1]
		Fnd.Tlbr.Shortcuts_c[$index_i]:=Fnd.Tlbr.Shortcuts_c[$index_i-1]
	End for 
	
	//Insert the button info into the toolbar button info stack
	Fnd.Tlbr.Names_c[$objectNumber_i-1]:=$buttonName_t
	Fnd.Tlbr.Labels_c[$objectNumber_i-1]:=$buttonLabel_t
	Fnd.Tlbr.IconNames_c[$objectNumber_i-1]:=$iconName_t
	Fnd.Tlbr.IconSets_c[$objectNumber_i-1]:=$iconSet_t
	Fnd.Tlbr.Types_c[$objectNumber_i-1]:=0
	Fnd.Tlbr.Enabled_c[$objectNumber_i-1]:=True  // DB050510
	Fnd.Tlbr.Methods_c[$objectNumber_i-1]:=$method_t
	Fnd.Tlbr.Shortcuts_c[$objectNumber_i-1]:=$shortcut_t
	
	Fnd.Tlbr.UsedObjects_i:=Fnd.Tlbr.UsedObjects_i+1
	
	Fnd.Tlbr.ButtonsAreValid_b:=False
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Maximum number of toolbar objects reached.")
End if 
