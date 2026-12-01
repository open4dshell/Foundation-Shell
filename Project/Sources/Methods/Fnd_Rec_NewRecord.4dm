//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_NewRecord ({->table})

// Creates a new record for the current table.

// Access: Shared

// Parameters: 
//   $inTable_ptr : Pointer : A pointer to the table to use (optional)

// Returns: Nothing

// Created by Dave Batton on Nov 28, 2003
// Modified by Dave Batton on Jan 21, 2004
//   This method now calls the Fnd_Hook_Rec_New as documented.
// Modified by Dave Batton on Jan 23, 2004
//   Rather than just calling Fnd_Hook_Rec_New, we now use the result.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inTable_ptr : Pointer)

var $table_ptr : Pointer
var $allowNew_b : Boolean

If (Count parameters>=1)
	$table_ptr:=$inTable_ptr
Else 
	$table_ptr:=Fnd_Gen_CurrentTable
End if 

$allowNew_b:=True
If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Rec_New")=1)
	EXECUTE METHOD("Fnd_Hook_Rec_New"; $allowNew_b; $table_ptr)
End if 

If ($allowNew_b)
	Fnd_IO_DisplayRecord($table_ptr; New record)
End if 

