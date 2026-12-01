//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_AddToListEditor (listname)

// Called from the Fnd_Hook_List_SetEditableLists method.

// Access: Shared

// Parameters: 
//   $listName_t : Text : The name of the list to make available.

// Returns: Nothing

// Created by Dave Batton on Nov 27, 2003
// Modified by Gary Boudreaux on Dec 21, 2008
//   Added parameter name to first line and corrected description in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($listName_t : Text)

Fnd_List_Init

If (Not(Is a list(Fnd.List.listOfLists)))
	Fnd.List.listOfLists:=New list
End if 
APPEND TO LIST(Fnd.List.listOfLists; $listName_t; 0)
