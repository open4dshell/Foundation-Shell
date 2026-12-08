//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_ShowTable (->table)

// Adds a table to the virtual structure arrays.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : A pointer to the table to let the user see

// Returns: Nothing

// Created by Dave Batton on Mar 4, 2004
// Modified by Gary Boudreaux on Dec 21, 2008
//   Added comment below to question whether an If test is correct
// Modified by: Walt Nelson (2/11/10) - added * to SET TABLE TITLES & SET FIELD TITLES
// Modification : Vincent TOURNIER(12/9/11)
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Thread-safe
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)

var $tableNumber_i; $nbrValidTables_i; $lastTableNumber_i : Integer

Fnd_VS_Init

// If all of the tables are currently included, then this is the first time this
//   routine has been called. Hide all of the tables so we can add them back in
//   one at a time.
// GB20081221: is this test valid in light of possible deleted tables?
$nbrValidTables_i:=0
$lastTableNumber_i:=Fnd_Shell_CommandWrapper("Get last table number")
For ($tableNumber_i; 1; $lastTableNumber_i)
	If (Is table number valid($tableNumber_i))
		$nbrValidTables_i:=$nbrValidTables_i+1
	End if 
End for 

Use (Storage.Fnd.VS)  // Around the test too, or a second process could clear what the first has just added.
	If (Storage.Fnd.VS.tables.length=$nbrValidTables_i)  // Modification : Vincent TOURNIER(9/12/11)
		Storage.Fnd.VS.tables.clear()
	End if 
End use 

Fnd_VS_AddTable($table_ptr)

Fnd_VS_ApplyTableTitles
Fnd_VS_ApplyFieldTitles(Table($table_ptr))
