// ----------------------------------------------------
// Object Method: [Fnd_SqNo].Fnd_SqNo_EditGroup.Fnd_SqNo_DesignerOnlyCheckbox_i

// Created by Dave Batton on Mar 25, 2004
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $designerOnlyFld_ptr : Pointer

$designerOnlyFld_ptr:=Fnd.SqNo.DesignerOnlyFld_ptr

Case of 
	: (Form event code=On Clicked)
		$designerOnlyFld_ptr->:=(Form.DesignerOnly_i=1)
End case 