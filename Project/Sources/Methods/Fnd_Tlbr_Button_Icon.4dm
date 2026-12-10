//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Icon (button name{; icon name{; icon set}}) --> Text

// Call this method to specify the name of a picture library image to
//   use as the button's icon.

// Access: Shared

// Parameters: 
//   $buttonName_t : Text : The name of the button to modify
//   $iconName_t : Text : The name of the picture to use as the icon (optional)
//   $iconSet_t : Text : On the modern toolbar, the icon set for this button only: Fnd_Tlbr_IconsClassic,
//     Fnd_Tlbr_IconsLucide, Fnd_Tlbr_IconsPhosphor, or "" for the one Fnd_Tlbr_Appearance sets (optional)

// Returns: 
//   $0 : Text : The name of the button's icon

// Created by Mark Mitchenall on 11/2/02
// Toolbar Component - © mitchenall.com 2002
// Modified by Dave Batton on Jan 6, 2005
//   Changed the method name from Fnd_Tlbr_Button_Icon_Set.
//   Added a call to Fnd_Tlbr_Init and updated the variable names.
//   Now returns the icon name, and made the second parameter optional.
//   No longer complains if the button name isn't found.
//   Modifies the icon name to include the proper size for the current toolbar style.
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-11 - optional icon set for the button
// ----------------------------------------------------

#DECLARE($buttonName_t : Text; $iconName_t : Text; $iconSet_t : Text) : Text

var $buttonNumber_i : Integer

Fnd_Tlbr_Init

$buttonNumber_i:=Fnd_Tlbr_Object_GetNumber($buttonName_t)

If ($buttonNumber_i>0)
	
	If (Count parameters>=2)
		//Only change the button text and invalidate the toolbar if the button text
		// has actually changed.
		If (Fnd.Tlbr.IconNames_c[$buttonNumber_i-1]#$iconName_t)
			Fnd.Tlbr.IconNames_c[$buttonNumber_i-1]:=$iconName_t
			Fnd.Tlbr.ButtonsAreValid_b:=False
		End if 
	End if 
	
	If (Count parameters>=3)
		If (Fnd.Tlbr.IconSets_c[$buttonNumber_i-1]#$iconSet_t)
			Fnd.Tlbr.IconSets_c[$buttonNumber_i-1]:=$iconSet_t
			Fnd.Tlbr.ButtonsAreValid_b:=False
		End if 
	End if 
	
	$iconName_t:=Fnd.Tlbr.IconNames_c[$buttonNumber_i-1]
End if 

return $iconName_t