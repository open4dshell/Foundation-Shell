//%attributes = {"invisible":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_Fnd_Dict

// Compiler directives for the dictionary module.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Rob Laveaux
// Updated by Ed Heckman, October 27, 2015
// WBS 29 October 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var <>Fnd_Dict_Initialized_b : Boolean
If (Not(<>Fnd_Dict_Initialized_b))
	var <>Fnd_Dict_LockCount_ai : Integer
	
	ARRAY TEXT(<>Fnd_Dict_Names_at; 0)
	ARRAY LONGINT(<>Fnd_Dict_RetainCounts_ai; 0)
	
	ARRAY TEXT(<>Fnd_Dict_Keys_at; 0; 0)
	ARRAY TEXT(<>Fnd_Dict_Values_at; 0; 0)
	ARRAY LONGINT(<>Fnd_Dict_DataTypes_ai; 0; 0)
End if 

var Fnd_Dict_Initialized_b : Boolean
