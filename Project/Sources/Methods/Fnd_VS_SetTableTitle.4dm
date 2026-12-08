//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_SetTableTitle (->table; title)

// Allows the developer to set a virtual table title for a single table.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : The table to rename
//   $title_t : Text : The virtual title

// Returns: None

// Created by Dave Batton on Jan 24, 2004
// Modified by: Walt Nelson (2/11/10) - added * to SET TABLE TITLES
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $title_t : Text)

var $entry_o : Object

Fnd_VS_Init

If (Is table number valid(Table($table_ptr)))
	$entry_o:=Fnd_VS_TableEntry(Table($table_ptr))
	If ($entry_o#Null)
		Use (Storage.Fnd.VS)
			$entry_o.name:=$title_t
		End use
	End if

	Fnd_VS_ApplyTableTitles
End if
