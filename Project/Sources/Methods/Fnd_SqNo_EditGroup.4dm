//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_EditGroup (record ID)

// Displays a dialog for editing the specified sequence number group.

// Access: Private

// Parameters: 
//   $id_i : Longint : A sequence number ID

// Returns: Nothing

// Created by Dave Batton on Nov 19, 2003
// Modified by Dave Batton on Jan 15, 2005
//   Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition when displaying alerts and confirms.
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($id_i : Integer)

var $width_i; $height_i : Integer
var $form_o : Object
var $table_ptr; $idFld_ptr; $recycleBinFld_ptr : Pointer
ARRAY LONGINT($reuse_ai; 0)


Fnd_SqNo_Init

$table_ptr:=Fnd.SqNo.Table_ptr
$idFld_ptr:=Fnd.SqNo.IDFld_ptr
$recycleBinFld_ptr:=Fnd.SqNo.RecycleBinFld_ptr

OK:=1  // In case we don't display the Confirm dialog.
If (Count users>1)  // If other users are online…
	Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB050115 - Modified  ` DB050528 - Changed from Fnd_Wnd_SetPosition.
	Fnd_Dlg_SetIcon(Fnd_Dlg_StopIcon)
	Fnd_Dlg_SetButtons(Fnd_Gen_GetString("Fnd_SqNo"; "ContinueButton"); Fnd_Gen_GetString("Fnd_SqNo"; "CancelButton"))
	Fnd_Dlg_Confirm(Fnd_Gen_GetString("Fnd_SqNo"; "EditWithUsersOnline"))
End if 

If (OK=1)
	READ WRITE($table_ptr->)
	QUERY($table_ptr->; $idFld_ptr->=$id_i)
	LOAD RECORD($table_ptr->)  // So we lock it to other users.
	
	If (Not(Locked($table_ptr->)))
		Fnd_Wnd_Title(Fnd_Gen_GetString("Fnd_SqNo"; "GroupWindowTitle"))  // DB050528 - Changed from Fnd_Wnd_SetTitle.
		Fnd_Wnd_Type(Movable dialog box)  // DB050528 - Changed from Fnd_Wnd_SetType.
		FORM GET PROPERTIES("Fnd_SqNo_EditGroup"; $width_i; $height_i)
		Fnd_Wnd_OpenWindow($width_i; $height_i)
		// The dialog's On Load fills these in from the record.
		$form_o:=New object("GroupName_t"; ""; "Label2_t"; ""; "Label3_t"; ""; "Label4_t"; ""; "NextNumber_i"; 0; "DesignerOnly_i"; 0; "Reuse"; New collection; "ReusePos"; 0)
		DIALOG("Fnd_SqNo_EditGroup"; $form_o)
		CLOSE WINDOW
		
		If (OK=1)
			// Convert the list of resuse numbers to an array of longints.      
			COLLECTION TO ARRAY($form_o.Reuse; $reuse_ai)
			VARIABLE TO BLOB($reuse_ai; $recycleBinFld_ptr->)
			SAVE RECORD($table_ptr->)
			// Don't unload the record here. We need some info from it outside of this method.
		End if 
		
		
	Else   // The record is locked.
		Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB050115 - Modified  ` DB050528 - Changed from Fnd_Wnd_SetPosition.
		Fnd_Dlg_SetIcon(Fnd_Dlg_StopIcon)
		Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "RecordInUse"))
	End if 
End if 