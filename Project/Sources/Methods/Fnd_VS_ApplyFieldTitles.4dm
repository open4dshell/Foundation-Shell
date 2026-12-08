//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_ApplyFieldTitles ($tableNumber_i : Integer)

// Gives 4D the field titles held for one table in Storage.Fnd.VS.tables (the *
//   of SET FIELD TITLES). Nothing happens for a table that is not in the
//   virtual structure.

// Access: Private

// Parameters:
//   $tableNumber_i : Integer : The table whose field titles to apply

// Returns:
//   Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10 - FND-35
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($tableNumber_i : Integer)

var $entry_o : Object

ARRAY TEXT($names_at; 0)
ARRAY INTEGER($numbers_ai; 0)

$entry_o:=Fnd_VS_TableEntry($tableNumber_i)

Case of 
	: ($entry_o=Null)  // Not one of the virtual structure's tables
		
	: (Fnd_Shell_IsPreemptive)
		Fnd_Gen_AskCooperative(Current method name; New collection($tableNumber_i))
		
	Else 
		COLLECTION TO ARRAY($entry_o.fields; $names_at; "name"; $numbers_ai; "number")
		//%T-
		SET FIELD TITLES((Table($tableNumber_i))->; $names_at; $numbers_ai; *)
		//%T+
End case 
