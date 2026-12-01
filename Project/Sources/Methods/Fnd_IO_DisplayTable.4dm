//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_DisplayTable (->table{; force new window})

// Displays the output list for the specified table.
// If the table has already been displayed in a process by this method, it is
//   brought to the front.  Otherwise a new process is created to display the
//   table.
// If the optional parameter is passed and is True, a new table is created
//   even if one already exists.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : A pointer to the table to display
//   $inForceNew_b : Boolean : Open a new window, even if one is already open? (optional)

// Returns: Nothing

// Created by Dave Batton on May 2, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $inForceNew_b : Boolean)

var $forceNew_b : Boolean
var $processNumber_i : Integer
var $processName_t : Text


If (Count parameters>=2)
	$forceNew_b:=$inForceNew_b
Else 
	$forceNew_b:=False
End if 

$processName_t:=Substring(Table name($table_ptr)+" List"; 1; 30)  // Process names are limited to 30 characters.

If ($forceNew_b)
	$processNumber_i:=New process("Fnd_IO_DisplayTable2"; Fnd_Gen_DefaultStackSize; $processName_t; $table_ptr)
	
Else 
	$processNumber_i:=New process("Fnd_IO_DisplayTable2"; Fnd_Gen_DefaultStackSize; $processName_t; $table_ptr; *)
	If ($processNumber_i>0)
		BRING TO FRONT($processNumber_i)
	End if 
End if 

