//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Editor

// Displays the Sequence Number Editor dialog.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 19, 2003
// Modified by Dave Batton on Jan 16, 2004
//   Moved the CLOSE WINDOW command to after the Fnd_Menu_Window_Remove call.
// Modified by Dave Batton on May 20, 2004
//   Removed an ORDER BY call and added a SORT LIST call.
//   Now even the record number based sequence numbers are sorted properly.
//   Now tests for the Menus component before calling menu routines.
// Modified by Dave Batton on Nov 9, 2004
//   Updated the window position preference name to include "Fnd_SqNo:".
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
//   Changed the call to Fnd_VS_TableName to Fnd_SqNo_TableName.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $groupName_t; $windowPrefName_t; $tableName_t : Text
var $tableNumber_i : Integer
var $form_o : Object
var $table_ptr; $idFld_ptr; $groupNameFld_ptr; $designerOnlyFld_ptr : Pointer

Fnd_SqNo_Init

$table_ptr:=Fnd.SqNo.Table_ptr
$idFld_ptr:=Fnd.SqNo.IDFld_ptr
$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr
$designerOnlyFld_ptr:=Fnd.SqNo.DesignerOnlyFld_ptr

If (Fnd_Gen_LaunchAsNewProcess(Current method name; "Fnd_SqNo: Editor Window"))
	Fnd_Gen_CurrentFormType(Fnd_Gen_SqNoEditorForm)
	
	Fnd_Gen_MenuBar
	
	OK:=1  // In case we don't display the Confirm dialog.
	If (Count users>1)  // If other users are online…
		Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
		Fnd_Dlg_Confirm(Fnd_Gen_GetString("Fnd_SqNo"; "OtherUsersOnline"))  // ...display a warning.
	End if 
	
	If (OK=1)
		// Find the sequence number records to display.
		READ ONLY($table_ptr->)  // We don't want to lock any records yet, since other users may need them.
		If (Not(Fnd_SqNo_IsInDesignGroup))
			QUERY($table_ptr->; $designerOnlyFld_ptr->=False)  // Give them access only to Administrator level sequence numbers.
		Else 
			ALL RECORDS($table_ptr->)
		End if 
		
		If ((Records in selection($table_ptr->)=0) & (Not(Fnd_SqNo_IsInDesignGroup)))
			Fnd_Dlg_SetIcon(Fnd_Dlg_StopIcon)
			Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "NothingToEdit"))
			
		Else 
			// Put the names of the records into a hierarchical list.
			$form_o:=New object("Label1_t"; ""; "NamesList_i"; New list)  // NamesList_i is the hierarchical list reference.
			While (Not(End selection($table_ptr->)))
				$groupName_t:=$groupNameFld_ptr->
				If ($groupName_t="*Table #@")
					$tableNumber_i:=Num(Substring($groupName_t; (Position("#"; $groupName_t)+1)))
					$tableName_t:=Fnd_SqNo_TableName(Table($tableNumber_i))
					$groupName_t:=Fnd_Gen_GetString("Fnd_SqNo"; "IDFieldGroupName"; $tableName_t)
				End if 
				APPEND TO LIST($form_o.NamesList_i; $groupName_t; $idFld_ptr->)
				SET LIST ITEM PROPERTIES($form_o.NamesList_i; $idFld_ptr->; True; Plain; 0)  // Make the item enterable.
				NEXT RECORD($table_ptr->)
			End while 
			
			SORT LIST($form_o.NamesList_i; >)  // DB040520 -  Added
			
			Fnd_Wnd_Type(Plain window)  // DB050528 - Changed from Fnd_Wnd_SetType.
			Fnd_Wnd_Title(Fnd_Gen_GetString("Fnd_SqNo"; "WindowTitle"))  // DB050528 - Changed from Fnd_Wnd_SetTitle.
			Fnd_Wnd_CloseBox(True)  // DB050528 - Changed from Fnd_Wnd_SetCloseBox.
			$windowPrefName_t:="Fnd_SqNo: Sequence Number Editor Window"
			Fnd_Wnd_UseSavedPosition($windowPrefName_t)  // DB041109 - Added the preference name.
			Fnd_Wnd_OpenWindow(400; 210)
			
			//If (Fnd_Gen_ComponentAvailable("Fnd_Menu"))  // DB040520 - Added this test.
			//EXECUTE METHOD("Fnd_Menu_Window_Add"; *)
			//End if 
			Fnd_Menu_Window_Add
			Fnd_Wnd_SendCloseRequests
			
			DIALOG("Fnd_SqNo_Editor"; $form_o)
			
			Fnd_Wnd_SavePosition($windowPrefName_t)  // DB041109 - Added the preference name.
			//If (Fnd_Gen_ComponentAvailable("Fnd_Menu"))  // DB040520 - Added this test.
			//EXECUTE METHOD("Fnd_Menu_Window_Remove"; *)
			//End if 
			Fnd_Menu_Window_Remove
			
			CLOSE WINDOW  // DB040116 - Moved this so it's called after Fnd_Menu_Window_Remove.
			
			UNLOAD RECORD($table_ptr->)  // Make sure we don't leave any records locked.
			CLEAR LIST($form_o.NamesList_i; *)
		End if 
	End if 
End if 
