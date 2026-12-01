//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_SaveListItems

// Assumes the proper [Fnd_List] record is loaded.
// Called from the Fnd_List_Editor and ListsCreateSystemLists2 methods.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Dec 15, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $formula_t : Text

If (Fnd.List.listItemsModified)
	$formula_t:=Command name(384)+"("+String(Fnd.List.listItems)+";\""+Fnd.List.selectedListName+"\")"  // 384 = SAVE LIST
	EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; $formula_t)
	
	Fnd_List_ListToRecord(Fnd.List.selectedListName)  // Save the list to the [Fnd_List] table so it can survive a structure update.
	Fnd.List.listItemsModified:=False
End if 