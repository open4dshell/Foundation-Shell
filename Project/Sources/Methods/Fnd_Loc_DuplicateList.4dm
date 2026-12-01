//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Loc_DuplicateList

// Duplicates a 4D list.  Used for creating new localizations.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 16, 2003
// Modified by : Vincent Tournier (06/17/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


var $listName_t; $newName_t : Text
ARRAY TEXT($list_at; 0)

$listName_t:=Request("Name of List to Duplicate:"; "Fnd_Find_EN")

If (OK=1)
	// BEGIN Modified by : Vincent Tournier(17/6/2011)
	// LIST TO ARRAY($listName_t;◊Fnd_Loc_TempArray_at)
	Fnd_Loc_ListToArray($listName_t; ->$list_at)
	// END Modified by : Vincent Tournier(17/6/2011)
	
	If (Size of array($list_at)>0)
		$newName_t:=Request("New List Name:"; $listName_t)
		
		If (OK=1)
			
			// BEGIN Modified by : Vincent Tournier(17/6/2011)
			// ARRAY TO LIST(◊Fnd_Loc_TempArray_at;$newName_t)
			Fnd_Loc_ArrayToList(->$list_at; $newName_t)
			// LIST TO ARRAY($listName_t;◊Fnd_Loc_TempArray_at)
			Fnd_Loc_ListToArray($listName_t; ->$list_at)
			// END Modified by : Vincent Tournier(17/6/2011)
			
			If (Size of array($list_at)>0)
				ALERT("The list has been created.")
			Else 
				ALERT("Unable to create the list.")
			End if 
		End if 
		
	Else 
		ALERT("The list named \""+$listName_t+"\" could not be found.")
	End if 
End if 
