//%attributes = {"invisible":true,"folder":"Fnd_VS","lang":"en"}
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
// ----------------------------------------------------

#DECLARE($tableNumber_i : Integer)

var $entry_o : Object

ARRAY TEXT($names_at; 0)
ARRAY INTEGER($numbers_ai; 0)

$entry_o:=Fnd_VS_TableEntry($tableNumber_i)

If ($entry_o#Null)
	COLLECTION TO ARRAY($entry_o.fields; $names_at; "name"; $numbers_ai; "number")
	SET FIELD TITLES((Table($tableNumber_i))->; $names_at; $numbers_ai; *)
End if
