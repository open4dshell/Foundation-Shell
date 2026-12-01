//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Count --> Longint

// Returns the number of buttons in the toolbar

// Access: Shared

// Parameters:
//   None

// Returns: 
//   $0 : Longint : Count

// Created by Rob Laveaux on December 24 2005
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE() : Integer

Fnd_Tlbr_Init

return Fnd.Tlbr.UsedObjects_i
