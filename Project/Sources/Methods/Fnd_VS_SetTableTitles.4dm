//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_SetTableTitles (->table titles; ->table numbers)

// Allows the developer to set virtual table titles. Designed to be called
//   as a replacement to 4D's SET TABLE TITLES command.

// Access: Shared

// Parameters: 
//   $tableNamesArray_ptr : Pointer : Array of table titles
//   $tableNumbersArray_ptr : Pointer : Array of table numbers

// Returns: None

// Created by Dave Batton on Jan 24, 2004
// Modified by: Walt Nelson (2/11/10) - added * to SET TABLE TITLES
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($tableNamesArray_ptr : Pointer; $tableNumbersArray_ptr : Pointer)

var $element_i; $tableNumber_i : Integer
var $entry_o : Object

Fnd_VS_Init

// Make sure the arrays passed in are valid.
Case of
	: (Size of array($tableNamesArray_ptr->)#Size of array($tableNumbersArray_ptr->))
		Fnd_Gen_BugAlert(Current method name; "The table name and number array sizes do not match.")

	Else
		// Copy the user's titles into Foundation's virtual structure.
		For ($element_i; 1; Size of array($tableNumbersArray_ptr->))
			$tableNumber_i:=$tableNumbersArray_ptr->{$element_i}
			$entry_o:=Fnd_VS_TableEntry($tableNumber_i)
			If (($entry_o=Null) & (Is table number valid($tableNumber_i)))
				Fnd_VS_AddTable(Table($tableNumber_i))
				$entry_o:=Fnd_VS_TableEntry($tableNumber_i)
			End if
			If ($entry_o#Null)
				Use (Storage.Fnd.VS)
					$entry_o.name:=$tableNamesArray_ptr->{$element_i}
				End use
			End if
		End for

		Fnd_VS_ApplyTableTitles
End case
