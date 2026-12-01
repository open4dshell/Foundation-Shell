//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_Editor

// Displays the List Editor window in a new process.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Dec 15, 2003
// Modified by Dave Batton on Jan 16, 2004
//   Moved the Fnd_Menu_Window_Remove method to after the CLOSE WINDOW call.
// Modified by Dave Batton on May 20, 2004
//   Now tests for the Menus component before calling menu routines.
//   Changed the Fnd_Loc_GetString calls to Fnd_Gen_GetString calls.
// Modified by Dave Batton on Jan 15, 2005
//   Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition when displaying alerts and confirms.
// Modified by Dave Batton on Apr 27, 2005
//   Changed the Fnd_Pref_SetWindow call to Fnd_Wnd_SavePosition so the List component remains optional.
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $windowPrefName_t : Text
var $nil_ptr : Pointer
var $width_i; $height_i : Integer

Fnd_List_Init

If (Fnd_Gen_LaunchAsNewProcess("Fnd_List_Editor"; "Fnd_List: Editor window"))
	If (Semaphore("<>Fnd_List_Editor"))
		Fnd_Dlg_SetIcon(Fnd_Dlg_StopIcon)
		Fnd_Wnd_Position(Fnd_Wnd_CenterOnScreen)
		Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_List"; "InUseMessage"))
		
	Else 
		Fnd_Gen_CurrentFormType(Fnd_Gen_ListEditorForm)
		
		Fnd_Gen_MenuBar
		
		If (Is a list(Fnd.List.listOfLists))
			CLEAR LIST(Fnd.List.listOfLists; *)
		End if 
		Fnd.List.listOfLists:=New list
		
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_List_SetEditableLists")=1)
			EXECUTE METHOD("Fnd_Hook_List_SetEditableLists"; *)  // Get the names of all editable lists.
		End if 
		
		$windowPrefName_t:="Fnd_List: List Editor Window"
		
		Fnd_Wnd_Title(Fnd_Gen_GetString("Fnd_List"; "EditorWindowTitle"))
		Fnd_Wnd_UseSavedPosition($windowPrefName_t)
		Fnd_Wnd_CloseBox(True)
		FORM GET PROPERTIES("Fnd_List_Editor"; $width_i; $height_i)
		Fnd_Wnd_OpenWindow($width_i; $height_i)
		
		
		Fnd_Menu_Window_Add
		
		Fnd_Wnd_SendCloseRequests
		
		DIALOG("Fnd_List_Editor"; Fnd.List)  // Inside the form, Form is Fnd.List
		Fnd_Wnd_SavePosition($windowPrefName_t)
		
		Fnd_Menu_Window_Remove
		
		
		CLOSE WINDOW
		
		Fnd_List_SaveListItems
		
		CLEAR LIST(Fnd.List.listOfLists; *)
		CLEAR LIST(Fnd.List.listItems; *)
		
		CLEAR SEMAPHORE("<>Fnd_List_Editor")
	End if 
End if 