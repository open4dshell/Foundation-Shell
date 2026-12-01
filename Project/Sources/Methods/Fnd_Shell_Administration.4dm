//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_Administration

// Displays Foundation's Administration dialog.
//   Every user can open it; 4D's Password Editor is offered only to the Designer, the
//   Administrator and the Administration group.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 19, 2003
// Modified by: Walt Nelson (2/4/10) - added Fnd_Gen_MenuBar to Fnd_Shell_Administration to fix bug with grayed out Menu after calling
// File->Administration on Win XP - Paul Norwood
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_List_Clear
Fnd_Wnd_Title(Fnd_Loc_GetString("Fnd_Shell"; "AdministrationWindowTitle"))

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_Administration")=1)
	Fnd.List.dialogShown:=False  // Hooks written for earlier versions display the dialog themselves.
	EXECUTE METHOD("Fnd_Hook_Shell_Administration"; *)
	
Else 
	// 4D's Password Editor, for administrators only. The dialog itself is for every user.
	If ((Current user="Designer") || (Current user="Administrator") || (User in group(Current user; "Administration")))
		Fnd_List_AddItem(Fnd_Loc_GetString("Fnd_Shell"; "PasswordEditor"); Command name(281))  // 281 = EDIT ACCESS
	End if 
	
	// Foundation's List Editor
	Fnd_List_AddItem(Fnd_Loc_GetString("Fnd_Shell"; "ListEditor"); "Fnd_List_Editor")
	
	// Foundation's Sequence Number Editor
	Fnd_List_AddItem(Fnd_Loc_GetString("Fnd_Shell"; "SequenceNumberEditor"); "Fnd_SqNo_Editor")
	
	// Import & Export Editors
	Fnd_List_AddItem(Fnd_Loc_GetString("Fnd_Shell"; "ImportEditor"); Command name(665)+"(\"\")")  // 665 = IMPORT TEXT
	Fnd_List_AddItem(Fnd_Loc_GetString("Fnd_Shell"; "ExportEditor"); Command name(666)+"(\"\")")  // 666 = EXPORT TEXT
	
	Fnd.List.dialogShown:=False
End if 

If (Not(Bool(Fnd.List.dialogShown)))
	Fnd_List_CommandDialog
End if 

Fnd_Menu_EnableDisableItems  // To re-enable the menus when there is no table open.

Fnd_Gen_MenuBar  // Walt Nelson (2/4/10)