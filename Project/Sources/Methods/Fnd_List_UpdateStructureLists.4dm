//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_UpdateStructureLists

// Copies the Foundation maintained lists to the 4D structure file.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Oct 11, 2003
// Modified by Dave Batton on Mar 20, 2004
//   The semaphores now use IP variables.
//   Localized the "Updating Lists" message.
//   Now properly restores the read/write state of the ◊Fnd_List_Table_ptr-> table.
// Modified by Dave Batton on May 30, 2004
//   Changed the Fnd_Loc_GetString calls to Fnd_Gen_GetString calls.
// Modified by Dave Batton on Jan 15, 2005
//   Displays the Updating Lists message only if there are lists to update.
//   Displays the message for an addtional 2 seconds so it can be read.
// Modified by Dave Batton on Feb 18, 2006
//   Removed an unused parameter.
// Modified by: Walt Nelson (2/3/11) - now calls Fnd_Host_SaveList, lists weren't updated at all
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $dataclass_o; $entity_o : Object
var $blob_x : Blob

Fnd_List_Init

$dataclass_o:=Fnd_List_Dataclass
If ($dataclass_o#Null)
	If (Not(Semaphore("$Fnd_List_Semaphore")))  // One structure update at a time; the host's lists are the shared resource.
		If (Is a list(Fnd.List.listOfLists))
			CLEAR LIST(Fnd.List.listOfLists; *)
		End if 
		Fnd.List.listOfLists:=New list
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_List_SetEditableLists")=1)
			EXECUTE METHOD("Fnd_Hook_List_SetEditableLists"; *)  // Get the names of all editable lists.
		End if 

		If (Application type#4D Server)
			If (Count list items(Fnd.List.listOfLists)>0)  // DB050115 - Added
				Fnd_Dlg_Message(Fnd_Gen_GetString("Fnd_List"; "UpdatingMessage"))  // DB060218
				DELAY PROCESS(Current process; 120)  // DB050115 - Added
			End if 
		End if 

		For each ($entity_o; $dataclass_o.query("List_Name != :1"; Storage.Fnd.List.infoName))
			$blob_x:=$entity_o.List_Blob  // A Blob variable, so the host method's typed parameter is satisfied
			EXECUTE METHOD("Fnd_Host_SaveList"; *; $entity_o.List_Name; $blob_x)  // Modified by: Walt Nelson (2/3/11)
		End for each 

		CLEAR SEMAPHORE("$Fnd_List_Semaphore")
		If (Application type#4D Server)
			Fnd_Dlg_MessageClose
		End if 
	End if 
End if 
