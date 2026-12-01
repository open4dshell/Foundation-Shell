// ----------------------------------------------------
// Object Method: [Fnd_SqNo].Fnd_SqNo_EditGroup.Fnd_SqNo_AutoFixButton_i

// Created by Dave Batton on Nov 27, 2003
// Modified by Dave Batton on Jan 15, 2005
//   Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition when displaying alerts and confirms.
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $tableNumber_i : Integer
var $table_ptr; $groupNameFld_ptr; $nextNumberFld_ptr : Pointer
var $itemTable_ptr : Pointer

$table_ptr:=Fnd.SqNo.Table_ptr
$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr
$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr

Case of 
	: (Form event code=On Clicked)
		// This button should be available only if we're editing a table ID group, but 
		//   let's be safe.
		If ($groupNameFld_ptr->#"*Table #@")
			Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
			Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
			Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "CannotFix"))
			
		Else 
			Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
			Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
			Fnd_Dlg_SetText(Fnd_Gen_GetString("Fnd_SqNo"; "AutoFixConfirm1"; Form.GroupName_t); Fnd_Gen_GetString("Fnd_SqNo"; "AutoFixConfirm2"))
			Fnd_Dlg_SetButtons("*"; "*")
			Fnd_Dlg_Display
			
			If (OK=1)
				$tableNumber_i:=Num(Substring($groupNameFld_ptr->; (Position("#"; $groupNameFld_ptr->)+1)))
				$itemTable_ptr:=Table($tableNumber_i)
				Fnd_SqNo_Fix($itemTable_ptr)
				LOAD RECORD($table_ptr->)  // Because SeqNoReset will unload it.
				Form.NextNumber_i:=$nextNumberFld_ptr->
				
				// Clear the Reuse numbers. They may be invalid.
				Form.Reuse:=New collection
				Form.ReusePos:=0
			End if 
		End if 
End case 


