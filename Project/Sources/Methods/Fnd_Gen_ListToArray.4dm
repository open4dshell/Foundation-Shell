//%attributes = {"invisible":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_ListToArray (list name; ->array)

// LIST TO ARRAY for Foundation's own choice lists, from any process, preemptive or not.
//   The array is empty if there is no such list. It cannot see the host's lists; use
//   Fnd_Loc_ListToArray for those.

// Never call this inside a Use block.

// Access: Private

// Parameters:
//   $listName_t : Text : The name of the list
//   $array_ptr : Pointer : A text array to receive its items

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

#DECLARE($listName_t : Text; $array_ptr : Pointer)

If (Fnd_Shell_IsPreemptive)
	Fnd_Init
	
	// A preemptive process means compiled code, where these lists cannot change, so each is read once.
	If ((Storage.Fnd.componentLists=Null) || (Storage.Fnd.componentLists[$listName_t]=Null))
		Fnd_Gen_RunCooperative("Fnd_Gen_StoreList"; $listName_t)
	End if 
	
	If ((Storage.Fnd.componentLists=Null) || (Storage.Fnd.componentLists[$listName_t]=Null))
		DELETE FROM ARRAY($array_ptr->; 1; Size of array($array_ptr->))  // It timed out, and has been reported.
	Else 
		COLLECTION TO ARRAY(Storage.Fnd.componentLists[$listName_t]; $array_ptr->)
	End if 
	
Else 
	//%T-
	LIST TO ARRAY($listName_t; $array_ptr->)
	//%T+
End if 
