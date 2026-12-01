// ----------------------------------------------------
// Object Method: [Fnd_SqNo].Fnd_SqNo_Editor.Fnd_SqNo_NamesList_i

// Created by Dave Batton on Nov 27, 2003
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $selectedItem_i; $groupID_i : Integer
var $groupName_t : Text
var $table_ptr; $groupNameFld_ptr : Pointer

$table_ptr:=Fnd.SqNo.Table_ptr
$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr

Case of 
	: (Form event code=On Double Clicked)
		$selectedItem_i:=Selected list items(Form.NamesList_i)
		If ($selectedItem_i>0)
			GET LIST ITEM(Form.NamesList_i; $selectedItem_i; $groupID_i; $groupName_t)
			//READ WRITE($table_ptr->)
			Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
			Fnd_SqNo_EditGroup($groupID_i)
			If (OK=1)
				If ($groupNameFld_ptr->#"*Table #@")
					SET LIST ITEM(Form.NamesList_i; $groupID_i; $groupNameFld_ptr->; $groupID_i)
					//REDRAW LIST(Form.NamesList_i)
				End if 
			End if 
			UNLOAD RECORD($table_ptr->)  // Make sure we don't leave any records locked.
		End if 
End case 