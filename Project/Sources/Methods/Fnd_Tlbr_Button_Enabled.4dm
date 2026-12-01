//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Enabled (buttonName; state)

//Set the enabled state of the toolbar item.

// Access: Shared

// Parameters: 
//   $objectName_t : Text : The button name to modify
//   $enabled_b : Boolean : True to enable the button

// Returns: Nothing

// Created by Mark Mitchenall on 11/3/02
// Toolbar Component - © mitchenall.com 2002
// Modified by Dave Batton on May 10, 2005
//   Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
// Modified by Ed Heckman, October 27, 2015
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($objectName_t : Text; $enabled_b : Boolean)

var $objectNumber_i : Integer

Fnd_Tlbr_Init

$objectNumber_i:=Fnd_Tlbr_Object_GetNumber($objectName_t)

If ($objectNumber_i>0)  // Don't worry if we don't find it. There are reasons it may not exist.
	
	If ($enabled_b)
		Fnd.Tlbr.Enabled_c[$objectNumber_i-1]:=True
		OBJECT SET ENABLED(*; "Fnd_Tlbr_PictureButton"+String($objectNumber_i)+"_i"; True)
	Else 
		Fnd.Tlbr.Enabled_c[$objectNumber_i-1]:=False
		OBJECT SET ENABLED(*; "Fnd_Tlbr_PictureButton"+String($objectNumber_i)+"_i"; False)
	End if 
	
End if 