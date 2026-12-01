//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_OpenTableDialog

// Displays a dialog with the names of all visible tables.  If the user selects
//   one it's displayed in a new window.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 2, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $table_ptr : Pointer

Fnd_Shell_Init
Fnd.Shell.openTableShown:=True  // Tells the caller of a hook that the dialog has been shown.

$table_ptr:=Fnd_Shell_SelectTable

If (Not(Is nil pointer($table_ptr)))
	Fnd_IO_DisplayTable($table_ptr; True)
End if 
