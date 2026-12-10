//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Tlbr_Clear


// Clears all items from the toolbar.


// Access: Shared


// Parameters: None


// Returns: Nothing


// Created by Dave Batton on Jan 27, 2005

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


var $objectNumber_i : Integer

Fnd_Tlbr_Init

For ($objectNumber_i; 1; Storage.Fnd.Tlbr.maxObjects)
	Fnd.Tlbr.Names_c[$objectNumber_i-1]:=""
	Fnd.Tlbr.Labels_c[$objectNumber_i-1]:=""
	Fnd.Tlbr.IconNames_c[$objectNumber_i-1]:=""
	Fnd.Tlbr.IconSets_c[$objectNumber_i-1]:=""
	Fnd.Tlbr.Types_c[$objectNumber_i-1]:=0
	Fnd.Tlbr.Enabled_c[$objectNumber_i-1]:=False
	Fnd.Tlbr.Methods_c[$objectNumber_i-1]:=""
	Fnd.Tlbr.Shortcuts_c[$objectNumber_i-1]:=""
End for 

Fnd.Tlbr.UsedObjects_i:=0
Fnd.Tlbr.ButtonsAreValid_b:=False
