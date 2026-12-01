//%attributes = {"invisible":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_Init

// Builds Storage.Fnd.List (the session state) and Fnd.List (the process and editor state) used by the Fnd_List routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 2, 2003
// Modified by Dave Batton on Mar 20, 2004
//   Added a variable for the semaphore name.
//   Updated the version.
// Modified by Dave Batton on May 20, 2004
//   Updated the version number to 4.0.3.
//   Removed the check for the Localization component.
//   Moved the version number to the new Fnd_List_Info method.
// Modified by Dave Batton on Apr 5, 2005
//   Initializes the new Choice List button variable.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Mod by Wayne Stewart, (2019-11-13) - Modify to use Fnd.List object
// Mod by Wayne Stewart, 2023-07-26
//   Moved the test for the semaphore to inside the initialisation routine
//   previously the semaphore was set and unset every time Fnd_XXX_Init is called
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $firstTime_b : Boolean
var $giveUpTime_i : Integer

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.List=Null) || (Not(Bool(Storage.Fnd.List.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.List=Null)
			Storage.Fnd.List:=New shared object("Initialized"; False; "initializing"; False; "infoName"; "Fnd_List_LastExit")  // infoName: the record that carries the last-exit stamp
		End if 
		Use (Storage.Fnd.List)
			$firstTime_b:=Not(Bool(Storage.Fnd.List.initializing))  // The first process to arrive does the work; the others wait below.
			Storage.Fnd.List.initializing:=True
		End use 
	End use 

	If (Not($firstTime_b))  // Another process is doing the setup: wait for it, as the old semaphore made callers wait.
		$giveUpTime_i:=Tickcount+(30*60)  // 30 seconds
		While ((Not(Bool(Storage.Fnd.List.Initialized))) & (Tickcount<$giveUpTime_i))
			DELAY PROCESS(Current process; 5)
		End while 
		If (Not(Bool(Storage.Fnd.List.Initialized)))  // It never finished (it may have aborted): do the setup here.
			Fnd_Gen_BugAlert(Current method name; "Another process did not finish initialising Fnd_List within 30 seconds; this one is doing it.")
			$firstTime_b:=True
		End if 
	End if 

	If ($firstTime_b)
		// Only a host has, or (with the developer's agreement) gets, the table. Foundation running on its own (the tests, the
		//   build) skips this: Fnd_Gen_VerifyStructureItem would ABORT the process on the missing table.
		If (Fnd_Gen_RunningInHost)
			If (Fnd_Gen_ConfirmCreateTable("Fnd_List"))  // Only with the developer's agreement
				Fnd_List_CreateTable  // Makes [Fnd_List] in the host if it is missing; a restart is needed before ORDA sees it
			End if 
			If (Fnd_Gen_TableExists("Fnd_List"))  // Declined, or a compiled host without it: Fnd_List does nothing, and Fnd_Gen_VerifyStructureItem would ABORT
				Fnd_Gen_VerifyStructureItem("Fnd_List"; "[Fnd_List]")
				Fnd_Gen_VerifyStructureItem("Fnd_List"; "[Fnd_List]ID"; Is longint)
				Fnd_Gen_VerifyStructureItem("Fnd_List"; "[Fnd_List]List_Name"; Is alpha field; True)
				Fnd_Gen_VerifyStructureItem("Fnd_List"; "[Fnd_List]List_Blob"; Is BLOB)
			End if 
		End if 
		Fnd_List_Localize
		Use (Storage.Fnd.List)
			Storage.Fnd.List.Initialized:=True  // Last, so a waiting process sees a finished setup.
		End use 
	End if 
End if 

If (Fnd.List.Initialized=Null)  // So we only do this once per process.
	Compiler_Fnd_List
	// The editor's state lives here too: Fnd_List_Editor and Fnd_List_EditOne2 pass this
	//   object to DIALOG, so inside their forms Form is this same object. Hierarchical
	//   list references are Integers, so they can live on an object; they are only
	//   valid in the process that made them, which the editor's one-at-a-time semaphore guarantees.
	Fnd.List:=New object(\
		"Initialized"; True; \
		"NewButtonLabel"; ""; \
		"useTypeAhead"; False; \
		"newButton"; 0; \
		"CancelButton"; 0; \
		"OKButton"; 0; \
		"listOfLists"; 0; \
		"listItems"; 0; \
		"editOneListItems"; 0; \
		"selectedListName"; ""; \
		"listItemsModified"; False; \
		"label1"; ""; \
		"label2"; ""; \
		"Commands"; New collection; \
		"Methods"; New collection)  // The Command Dialog's names and the host methods they run, in step; see Fnd_List_AddItem
End if 
