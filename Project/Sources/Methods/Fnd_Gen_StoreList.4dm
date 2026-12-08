//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_Gen_StoreList (list name)

// Reads one of Foundation's own choice lists into Storage.Fnd.componentLists. Run it only
//   through Fnd_Gen_ListToArray: reading a list is not thread-safe, so this must never be
//   marked as capable.

// Access: Private

// Parameters:
//   $listName_t : Text : The name of the list

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

#DECLARE($listName_t : Text)

var $items_c : Collection

ARRAY TEXT($items_at; 0)

Fnd_Init

LIST TO ARRAY($listName_t; $items_at)
$items_c:=New collection
ARRAY TO COLLECTION($items_c; $items_at)

Use (Storage.Fnd)
	If (Storage.Fnd.componentLists=Null)
		Storage.Fnd.componentLists:=New shared object
	End if 
	
	Use (Storage.Fnd.componentLists)
		Storage.Fnd.componentLists[$listName_t]:=$items_c.copy(ck shared; Storage.Fnd.componentLists)
	End use 
End use 
