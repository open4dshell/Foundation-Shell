//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Divider_Add

// Adds a divider line to the toolbar object list.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Mark Mitchenall on 7/2/02
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $objectNumber_i : Integer

Fnd_Tlbr_Init

$objectNumber_i:=Fnd.Tlbr.UsedObjects_i+1

If ($objectNumber_i<=Storage.Fnd.Tlbr.maxObjects)
	//input the button info into the toolbar button info stack
	Fnd.Tlbr.Names_c[$objectNumber_i-1]:="--Line"
	Fnd.Tlbr.Types_c[$objectNumber_i-1]:=4
	
	Fnd.Tlbr.UsedObjects_i:=$objectNumber_i
	
	Fnd.Tlbr.ButtonsAreValid_b:=False
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Maximum number of toolbar objects reached.")
End if 
