//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_OpenTableAdd (->table{; ->table2...})

// Adds the table(s) to the list of tables displayed in the Open Table dialog.
// Tables are displayed in the order they are passed to this method.

// Access: Shared

// Parameters: 
//   $1..$N : Pointer : The table to add

// Returns: Nothing

// Created by Dave Batton on Mar 23, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// ==== BEGIN COMPILER DECLARATION BLOCK
// ---- 4D 20 R3 and later
#DECLARE( ...  : Pointer)
// ---- 4D 20 R2 and earlier
//C_POINTER(${1})
// ==== END COMPILER DECLARATION BLOCK

var $parameter_i : Integer

Fnd_Shell_Init

For ($parameter_i; 1; Count parameters)
	Fnd.Shell.TablePtrs.push(${$parameter_i})
	Fnd.Shell.TableNames.push(Fnd_VS_TableName(${$parameter_i}))
End for 
