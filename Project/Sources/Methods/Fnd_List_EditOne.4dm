//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_EditOne (list name)

// Call this method to edit the specified list in a semi-modal dialog.

// Access: Shared

// Parameters: 
//   $listName_t : Text : The name of the list

// Returns: Nothing

// Created by Dave Batton on Oct 11, 2003
// Modified by Dave Batton on Jun 16, 2004
//   Localized the error message.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($listName_t : Text)

var $semaphore_t : Text
var $processNumber_i : Integer


$semaphore_t:="<>Fnd_List: "+$listName_t  // Notice this is a global semaphore.

If (Semaphore($semaphore_t))
	Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_List"; "ListIsNotAvailable"; $listName_t))
	
Else 
	$processNumber_i:=New process("Fnd_List_EditOne2"; Fnd_Gen_DefaultStackSize; "Fnd_List Editor"; $listName_t)
	
	// Now wait until it's done.
	Repeat 
		DELAY PROCESS(Current process; 5)
	Until (Process state($processNumber_i)<0)
	
	// Now we can return control to the calling process, and it can safely get the 
	//   updated information from the list.
	CLEAR SEMAPHORE($semaphore_t)
End if 