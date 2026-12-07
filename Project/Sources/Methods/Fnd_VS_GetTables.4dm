//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_GetTables (->pointer array{; ->text array})

// Returns in the passed arrays the names of and pointers to all of the visible tables.
// Returns the arrays already sorted in the order the developer wants them sorted.

// Access: Shared

// Parameters: 
//   $tablePtrsArray_ptr : Pointer : A pointer to a pointer array to receive the table pointers
//   $tableNamesArray_ptr : Pointer : A pointer to a text array to receive the table names (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 2, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Now returns virtual table names.
// Modified by: Wayne Stewart (27/02/09)
//   Now excludes tables starting with Fnd_ if they are invisible or not
// WBS 01 DEC 2024: Swap to Var and Declare
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($tablePtrsArray_ptr : Pointer; $tableNamesArray_ptr : Pointer)

var $tableNumber_i; $element_i : Integer
var $lastTableNumber_i : Integer
var $invisible_b; $FndTable_b : Boolean


Fnd_VS_Init

If (Count parameters>=2)
	ARRAY TEXT($tableNamesArray_ptr->; 0)  // Reset the array
End if 

ARRAY POINTER($tablePtrsArray_ptr->; 0)

$lastTableNumber_i:=Fnd_Shell_CommandWrapper("Get last table number")
For ($tableNumber_i; 1; $lastTableNumber_i)
	If (Is table number valid($tableNumber_i))
		GET TABLE PROPERTIES($tableNumber_i; $invisible_b)
		// Modified by: Wayne Stewart (27/02/09)
		$FndTable_b:=(Position("Fnd"; Table name($tableNumber_i))#0)  //  Also exclude table names with Fnd in them
		If (Not($invisible_b) & Not($FndTable_b))  // Include only visible tables, non shell tables
			If (Not(Fnd_VS_WasSubtable(Table($tableNumber_i))))  // Don't include subtables that were automatically changed to tables with v11.
				APPEND TO ARRAY($tablePtrsArray_ptr->; Table($tableNumber_i))
				If (Count parameters>=2)
					APPEND TO ARRAY($tableNamesArray_ptr->; Fnd_VS_TableName(Table($tableNumber_i)))
				End if 
			End if 
		End if 
	End if 
End for 
