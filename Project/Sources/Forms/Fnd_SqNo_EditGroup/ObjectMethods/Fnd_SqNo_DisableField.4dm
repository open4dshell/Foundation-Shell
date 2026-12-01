// ----------------------------------------------------
// Object Method: [Fnd_SqNo].Fnd_SqNo_EditGroup.Fnd_SqNo_EditGroupName_t

// Created by Dave Batton on Mar 25, 2004
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $groupNameFld_ptr : Pointer

$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr

Case of 
	: (Form event code=On Data Change)
		$groupNameFld_ptr->:=Form.GroupName_t
End case 