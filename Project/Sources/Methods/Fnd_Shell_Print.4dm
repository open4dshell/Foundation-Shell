//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_Print

// Displays the list of printing options.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 30, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Wnd_Title(Fnd_Loc_GetString("Fnd_Shell"; "PrintWindowTitle"))
Fnd_List_Clear

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_Print")=1)
	Fnd.List.dialogShown:=False  // Hooks written for earlier versions display the dialog themselves.
	EXECUTE METHOD("Fnd_Hook_Shell_Print"; *)
	
Else 
	Fnd_List_AddItem(Fnd_Loc_GetString("Fnd_Shell"; "ReportEditor"); "Fnd_Prnt_QuickReportEditor")  // 4D's Quick Report Editor
	Fnd_List_AddItem(Fnd_Loc_GetString("Fnd_Shell"; "LabelEditor"); "Fnd_Prnt_LabelEditor")  // 4D's Label Editor
	Fnd.List.dialogShown:=False
End if 

If (Not(Bool(Fnd.List.dialogShown)))
	Fnd_List_CommandDialog
End if 

Fnd_Menu_EnableDisableItems  // To re-enable the menus when there is no table open.