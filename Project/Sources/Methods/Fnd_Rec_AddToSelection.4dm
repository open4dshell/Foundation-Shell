//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_AddToSelection (record number)

// Adds the record to the current selection. Designed to be called from
//   an output form.  See Fnd_IO_FormMethod.

// Access: Shared

// Parameters: 
//   $recordNumber_i : Longint : Record number

// Returns: Nothing

// Created by Dave Batton on May 2, 2003
// Modified by Dave Batton on Feb 20, 2004
//   Switched from using Current form table to Fnd_Gen_CurrentTable.
// Modified by Dave Batton on May 23, 2004
//   It's now safe to pass 4D's No Current Record constant to this method.
//   Now checks to make sure the record isn't already in the selection.
// Modified by Dave Batton on Mar 2, 2006
//   Added support for the Fnd_Out component.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($recordNumber_i : Integer)

var $element_i : Integer


Case of 
	: ($recordNumber_i=No current record)
		// There's nothing to do.
		
		
	: (Fnd_Out_Active)
		EXECUTE METHOD("Fnd_Out_AddToSelection"; *; $recordNumber_i)
		
		
	Else 
		ARRAY LONGINT($recordNumberArray_ai; 0)
		LONGINT ARRAY FROM SELECTION(Fnd_Gen_CurrentTable->; $recordNumberArray_ai)
		
		// If this record isn't already in the selection, add it.
		$element_i:=Find in array($recordNumberArray_ai; $recordNumber_i)
		If ($element_i=-1)
			$element_i:=Size of array($recordNumberArray_ai)+1
			INSERT IN ARRAY($recordNumberArray_ai; $element_i)
			$recordNumberArray_ai{$element_i}:=$recordNumber_i
			CREATE SELECTION FROM ARRAY(Fnd_Gen_CurrentTable->; $recordNumberArray_ai)
			Fnd_Gen_SelectionChanged  // Always call this after changing the selection.
		End if 
		
		// Highlight the record.
		ARRAY LONGINT($recordNumberArray_ai; 1)
		$recordNumberArray_ai{1}:=$recordNumber_i
		CREATE SET FROM ARRAY(Fnd_Gen_CurrentTable->; $recordNumberArray_ai)
		HIGHLIGHT RECORDS
		
		ARRAY LONGINT($recordNumberArray_ai; 0)  // Clear the array.
End case 
