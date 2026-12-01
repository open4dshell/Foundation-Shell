//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Name (index) --> name

// Returns the name of the nth button in the toolbar.

// Access: Shared

// Parameters: 
//   $index_i : Index :The index number of the buttton (1 - count)

// Returns: 
//   $buttonName_t : Text : Button name

// Created by Rob Laveaux on December 24 2005
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($index_i : Integer)->$buttonName_t : Text

Fnd_Tlbr_Init

If ($index_i<=Fnd.Tlbr.UsedObjects_i)
	$buttonName_t:=Fnd.Tlbr.Names_c[$index_i-1]
Else 
	Fnd_Gen_BugAlert(Current method name; "Index out of range.")
End if 

return $buttonName_t
