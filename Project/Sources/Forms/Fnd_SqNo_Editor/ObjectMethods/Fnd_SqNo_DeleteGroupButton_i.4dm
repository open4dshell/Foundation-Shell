// ----------------------------------------------------
// Object Method: [Fnd_SqNo].Fnd_SqNo_Editor.Fnd_SqNo_DeleteGroupButton_i

// Created by Dave Batton on Nov 29, 2003
// Modified by Dave Batton on Jan 15, 2005
//   Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition when displaying alerts and confirms.
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Dave Batton on Sep 23, 2005
//   Restored the confirm dialog message that seems to have disappeared after the previous update.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $selectedItem_i; $groupID_i : Integer
var $message_t; $groupName_t : Text
var $table_ptr; $idFld_ptr : Pointer

$table_ptr:=Fnd.SqNo.Table_ptr
$idFld_ptr:=Fnd.SqNo.IDFld_ptr

Case of 
	: (Form event code=On Clicked)
		$selectedItem_i:=Selected list items(Form.NamesList_i)
		
		If ($selectedItem_i>0)
			GET LIST ITEM(Form.NamesList_i; $selectedItem_i; $groupID_i; $groupName_t)
			
			$message_t:=Fnd_Gen_GetString("Fnd_SqNo"; "DeleteSeqNoGroup"; $groupName_t)
			
			Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
			Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
			Fnd_Dlg_SetButtons(Fnd_Gen_GetString("Fnd_SqNo"; "DeleteButton"); "*")
			Fnd_Wnd_Title(Fnd_Gen_GetString("Fnd_SqNo"; "WindowTitle"))  // DB050528 - Changed from Fnd_Wnd_SetTitle.
			Fnd_Gen_GetString("Fnd_SqNo"; "DeleteSeqNoGroup"; $groupName_t)
			Fnd_Dlg_Confirm($message_t)
			
			If (OK=1)
				READ WRITE($table_ptr->)
				QUERY($table_ptr->; $idFld_ptr->=$groupID_i)
				
				If (Locked($table_ptr->))
					Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
					Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
					Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "DeleteRecordLocked"))
					
				Else 
					DELETE RECORD($table_ptr->)
					DELETE FROM LIST(Form.NamesList_i; *; *)
					$groupID_i:=0
					SELECT LIST ITEMS BY POSITION(Form.NamesList_i; 0)
					//REDRAW LIST(Form.NamesList_i)
				End if 
			End if 
			
		Else 
			Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
			Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
			Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "DeleteRecordSelect"))
		End if 
End case 
