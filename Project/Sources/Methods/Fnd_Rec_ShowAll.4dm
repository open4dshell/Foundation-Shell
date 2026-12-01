//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_ShowAll ({->table})

// Updates the selection to include all records.  If the Macintosh Option
//   key or Windows Alt key is down, the selection is reduced to no records.

// Access: Shared

// Parameters: 
//   $inTable_ptr : Pointer : A pointer to the table to use (optional)

// Returns: Nothing

// Created by Dave Batton on Nov 28, 2003
// Modified by Dave Batton on Mar 30, 2004
//   No longer does anything (including cause errors) if the pointer is nil.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inTable_ptr : Pointer)

var $table_ptr : Pointer

If (Count parameters>=1)
	$table_ptr:=$inTable_ptr
Else 
	$table_ptr:=Fnd_Gen_CurrentTable
End if 

If (Not(Is nil pointer($table_ptr)))  // DB040330
	If (Macintosh option down)
		REDUCE SELECTION($table_ptr->; 0)
	Else 
		ALL RECORDS($table_ptr->)
	End if 
	
	Fnd_Gen_SelectionChanged  // Always call this after changing the selection.
End if 
