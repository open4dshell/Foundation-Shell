//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_SetFieldTitles (->table; ->field titles; ->field numbers)

// Allows the developer to set virtual field titles. Designed to be called
//   as a replacement to 4D's SET FIELD TITLES command.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : The table to use
//   $fieldNamesArray_ptr : Pointer : Array of field titles
//   $fieldNumbersArray_ptr : Pointer : Array of field numbers

// Returns: None

// Created by Dave Batton on Jan 24, 2004
//[1] Modified by: John Craig (7/2/09) moved $tableNumber_i:=Table($table_ptr) outside the If (Is table number valid($tableNumber_i)) call so it would actually get set.
// Modification : Vincent TOURNIER(12/9/11)
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $fieldNamesArray_ptr : Pointer; $fieldNumbersArray_ptr : Pointer)

var $tableNumber_i; $element_i : Integer
var $entry_o : Object

$tableNumber_i:=Table($table_ptr)  //[1] Modified by: John Craig (7/2/09) moved this outside the If (Is table number valid($tableNumber_i)) call

Fnd_VS_Init

$entry_o:=Fnd_VS_TableEntry($tableNumber_i)

If ($entry_o#Null)
	// Make sure the arrays passed in are reasonably valid.
	Case of 
		: (Size of array($fieldNamesArray_ptr->)#Size of array($fieldNumbersArray_ptr->))
			Fnd_Gen_BugAlert(Current method name; "The field name and field number array sizes do not match.")
			
		Else 
			// Copy the user's titles into Foundation's virtual structure.
			Use (Storage.Fnd.VS)
				$entry_o.fields.clear()
				For ($element_i; 1; Size of array($fieldNumbersArray_ptr->))
					$entry_o.fields.push(New shared object("number"; $fieldNumbersArray_ptr->{$element_i}; "name"; $fieldNamesArray_ptr->{$element_i}))
				End for 
			End use 
			
			Fnd_VS_ApplyFieldTitles($tableNumber_i)
	End case 
End if 
