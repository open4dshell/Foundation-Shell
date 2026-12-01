// ----------------------------------------------------
// Object Method: [Fnd_SqNo].Fnd_SqNo_Editor.<>Fnd_SeqNo_AddGroupButton_i

// Created by Dave Batton on Dec 8, 2003
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $groupName_t; $baseName_t : Text
var $counter_i; $groupID_i : Integer
var $table_ptr; $idFld_ptr; $groupNameFld_ptr; $nextNumberFld_ptr; $designerOnlyFld_ptr : Pointer

$table_ptr:=Fnd.SqNo.Table_ptr
$idFld_ptr:=Fnd.SqNo.IDFld_ptr
$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr
$designerOnlyFld_ptr:=Fnd.SqNo.DesignerOnlyFld_ptr
$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr

Case of 
	: (Form event code=On Clicked)
		// Find/create a unique group name.
		$baseName_t:=Fnd_Gen_GetString("Fnd_SqNo"; "NewGroupDefault")
		$counter_i:=1
		$groupName_t:=$baseName_t
		While (Find in field($groupNameFld_ptr->; $groupName_t)#No current record)
			$counter_i:=$counter_i+1
			$groupName_t:=$baseName_t+" "+String($counter_i)
		End while 
		
		CREATE RECORD($table_ptr->)
		$idFld_ptr->:=Sequence number($table_ptr->)  // Ironic, isn't it?  :-)
		$groupNameFld_ptr->:=$groupName_t
		$designerOnlyFld_ptr->:=True
		$nextNumberFld_ptr->:=1  // Better than zero.
		SAVE RECORD($table_ptr->)
		
		READ WRITE($table_ptr->)
		
		// Add the item to the top of the list.
		APPEND TO LIST(Form.NamesList_i; $groupNameFld_ptr->; $idFld_ptr->)
		//REDRAW LIST(Form.NamesList_i)
		
		$groupID_i:=$idFld_ptr->
		Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
		Fnd_SqNo_EditGroup($groupID_i)
		
		If (OK=1)
			SET LIST ITEM(Form.NamesList_i; $groupID_i; $groupNameFld_ptr->; $groupID_i)
			SELECT LIST ITEMS BY REFERENCE(Form.NamesList_i; $groupID_i)
			
		Else 
			// Cancel was pressed, so we need to delete the record we created above.
			DELETE RECORD($table_ptr->)
			DELETE FROM LIST(Form.NamesList_i; $groupID_i)
		End if 
		
		//REDRAW LIST(Form.NamesList_i)
		UNLOAD RECORD($table_ptr->)  // Make sure we don't leave any records locked.
End case 
