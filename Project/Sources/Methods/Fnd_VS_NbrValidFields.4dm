//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}

// ----------------------------------------------------
// Project Method: Fnd_VS_NbrValidFields ($tableNumber_i : Integer) --> Integer

// Counts the fields of a table that the virtual structure treats as valid.

// Two negative results are error codes rather than counts, so test for them
//   before using the number:

// ```
//   -1  no table number was passed
//   -2  the table number is not a valid table
// ```

// Access: Shared

// Parameters:
//   $tableNumber_i : Integer : The table to scan

// Returns:
//   $nbrValidFields_i : Integer : The count, or -1 / -2 as above

// Created by Vincent Tournier (2011-12-17)
// Modified by Ed Heckman, October 27, 2015
// WBS 30 NOV 2024: Swap to Var and Declare
// Now returns -1 for no table passed and -2 for invalid table number
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($tableNumber_i : Integer)->$nbrValidFields_i : Integer
var $element_i; $lastFieldNumber_i : Integer  // loop indice

Case of 
	: (Count parameters=0)
		Fnd_Gen_BugAlert(Current method name; "You must specify a table number.")
		$nbrValidFields_i:=-1
		
	: (Not(Is table number valid($tableNumber_i)))
		Fnd_Gen_BugAlert(Current method name; "Invalid table number.")
		$nbrValidFields_i:=-2
		
	Else 
		$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableNumber_i)
		
		For ($element_i; 1; $lastFieldNumber_i)
			If (Is field number valid($tableNumber_i; $element_i))
				$nbrValidFields_i:=$nbrValidFields_i+1
			End if 
		End for 
End case 

