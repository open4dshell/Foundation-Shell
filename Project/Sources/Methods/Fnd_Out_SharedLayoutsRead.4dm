//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SharedLayoutsRead ({$inTableNumber_i : Integer}) --> $shared_o : Object

// Reads a table's shared layouts afresh from the shared preference - the
//   current table's without a table number. Never writes: a table with none
//   gives an empty collection.

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table (optional, default the current table)

// Returns:
//   $shared_o : Object : layouts:Collection - always present, possibly empty

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer)->$shared_o : Object

var $tableNumber_i : Integer

$tableNumber_i:=Choose(Count parameters>=1; $inTableNumber_i; Fnd.out.currentTable)

$shared_o:=Null

// Read only: Fnd_Pref_GetObject writes its default when the item is missing
If (Fnd_Pref_GetSharedValue(Fnd_Out_SharedPrefName($tableNumber_i); ->$shared_o))
End if

If ($shared_o=Null) || ($shared_o.layouts=Null)
	$shared_o:=New object("layouts"; New collection)
End if
