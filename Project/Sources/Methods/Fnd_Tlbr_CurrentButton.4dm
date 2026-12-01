//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_CurrentButton ({button name}) --> Text

// Sets and gets the button specified as the "current" button.
// This is for the new Mac OS X style "Prefs" style button.

// Access: Shared

// Parameters: 
//   $newButtonName_t : Text : The name of the button to make the current button (optional)

// Returns: 
//   $0 : Text : The name of the current button

// Created by Dave Batton on Apr 12, 2005
// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter description in header
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($newButtonName_t : Text) : Text

Fnd_Tlbr_Init

If (Count parameters>=1)
	Fnd.Tlbr.CurrentButton_t:=$newButtonName_t
	Fnd.Tlbr.ButtonsAreValid_b:=False
	Fnd_Tlbr_UpdateButtons
End if 

return Fnd.Tlbr.CurrentButton_t
