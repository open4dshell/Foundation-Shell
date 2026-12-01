//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_Modify

// Displays a dialog allowing the user to modify all of the records in the current selection.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Dec 4, 2005
// Modified by Dave Batton on Mar 2, 2006
//   Added support for the Fnd_Out component.
// Modified by: Walt Nelson (2/23/10) - to use preserve automatic relations status
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $width_i; $height_i; $lockedCount_i : Integer
var $boolean_b; $wasReadOnly_b : Boolean
C_BOOLEAN($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
var $windowTitle_t; $msg_t; $oldErrorHandler_t : Text
var $nil_ptr; $table_ptr : Pointer
var $form_o; $formula_o : Object
var $formula_t : Text

Fnd_Rec_Init

// Add the default search fields if the developer didn't add any.
$table_ptr:=Fnd.Rec.Table_ptr

If (Fnd.Rec.Fields_c.length=0)
	Fnd_Rec_AddTable($table_ptr)  // Load the collections with field pointers and names.
End if 

Fnd.Rec.TableName_t:=Fnd_VS_TableName($table_ptr)

$windowTitle_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModWindowTitle")

Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
Fnd_Wnd_Type(Movable form dialog box)
Fnd_Wnd_Title($windowTitle_t)

FORM GET PROPERTIES("Fnd_Rec_Modify"; $width_i; $height_i)
$width_i:=$width_i+Fnd_Rec_GetExtraWidth
Fnd_Wnd_OpenWindow($width_i; $height_i)

// The dialog's On Load completes the labels and the pop-ups.
//   Fields and Values are the pop-ups' objects: values are the texts, index (0-based) the choice.
$form_o:=New object("editor"; 0; "Label_t"; ""; "FieldNameLabel_t"; ""; "NewValueLabel_t"; ""; \
	"Value_t"; Fnd.Rec.Value_t; "Formula_t"; Fnd.Rec.Formula_t; \
	"Fields"; New object("values"; Fnd.Rec.FieldNames_c; "index"; Fnd.Rec.FieldIndex_i); \
	"Values"; New object("values"; Fnd.Rec.Values_c; "index"; Fnd.Rec.ValueIndex_i))
DIALOG("Fnd_Rec_Modify"; $form_o)
CLOSE WINDOW

Fnd.Rec.FieldIndex_i:=$form_o.Fields.index  // What was chosen is offered again next time, as the old variables were.
Fnd.Rec.ValueIndex_i:=$form_o.Values.index
Fnd.Rec.Value_t:=$form_o.Value_t
Fnd.Rec.Formula_t:=$form_o.Formula_t  // What the later steps read.


If (($form_o.editor=1) && (Fnd.Rec.EditorButtonMethod_t#""))  // If the developer has overriden the default behavior.
	EXECUTE FORMULA(Fnd.Rec.EditorButtonMethod_t)
	
Else 
	Case of 
		: (($form_o.editor=1) && (Application version<"0800"))  // The EDIT FORMULA command wasn't available in 4D 2003.
			Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
			Fnd_Wnd_Type(Movable form dialog box)
			Fnd_Wnd_Title($windowTitle_t)
			Fnd_Wnd_OpenFormWindow($nil_ptr; "Fnd_Rec_ModFormula")
			$formula_o:=New object("Label_t"; ""; "Formula_t"; Fnd.Rec.Formula_t)
			DIALOG("Fnd_Rec_ModFormula"; $formula_o)
			CLOSE WINDOW
			Fnd.Rec.Formula_t:=$formula_o.Formula_t
			
		: ($form_o.editor=1)
			$formula_t:=Fnd.Rec.Formula_t  // EDIT FORMULA writes to a variable, which EXECUTE FORMULA could no longer see.
			EDIT FORMULA($table_ptr->; $formula_t)
			Fnd.Rec.Formula_t:=$formula_t
			
		: (OK=1)
			// Just use the formula built by the dialog.
	End case 
	
	// Confirm that the user wants to modify the records.
	If ((OK=1) & (Fnd.Rec.Formula_t#""))
		If (Fnd_Out_Active)  // DB060302
			EXECUTE METHOD("Fnd_Out_SynchroniseSelection"; *)
		End if 
		
		Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
		Fnd_Wnd_Type(Movable form dialog box)
		Fnd_Wnd_Title($windowTitle_t)
		If (Records in selection($table_ptr->)=1)
			$msg_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModModifyOne")
		Else 
			$msg_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModModifyMany"; String(Records in selection($table_ptr->)))
		End if 
		Fnd_Dlg_SetText($msg_t; Fnd_Gen_GetString("Fnd_Rec"; "ModConfirm"))
		Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
		Fnd_Dlg_SetButtons("*"; "*")
		OK:=Fnd_Dlg_Display
	End if 
	
	// Run the formula.
	GET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
	
	If ((OK=1) & (Fnd.Rec.Formula_t#""))
		$wasReadOnly_b:=Read only state($table_ptr->)
		$oldErrorHandler_t:=Method called on error
		READ WRITE($table_ptr->)
		SET AUTOMATIC RELATIONS(True; True)
		MESSAGES ON
		START TRANSACTION
		
		ON ERR CALL("Fnd_Gen_SilentError")
		Error:=0
		
		APPLY TO SELECTION($table_ptr->; EXECUTE FORMULA(Fnd.Rec.Formula_t))
		
		ON ERR CALL($oldErrorHandler_t)
		
		If (Error=0)
			VALIDATE TRANSACTION
			FLUSH CACHE  // Save any changes.
			
			// Handle any locked records here.
			$lockedCount_i:=Records in set("LockedSet")
			If ($lockedCount_i#0)
				Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
				Fnd_Wnd_Type(Movable form dialog box)
				Fnd_Wnd_Title("Modify Records")
				If ($lockedCount_i=1)
					$msg_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModOneLocked")
				Else 
					$msg_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModManyLocked"; String($lockedCount_i))
				End if 
				Fnd_Dlg_SetText(Fnd_Gen_GetString("Fnd_Rec"; "ModLockedTitle"); $msg_t)
				Fnd_Dlg_SetButtons("*"; "*")
				Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
				OK:=Fnd_Dlg_Display
				If (OK=1)
					USE SET("LockedSet")
				End if 
				CLEAR SET("LockedSet")
			End if 
			
			Fnd_Gen_SelectionChanged
			
		Else 
			CANCEL TRANSACTION  // JDH 20230207 Opposes existing Validate Transaction, above.
			Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
			Fnd_Wnd_Type(Movable form dialog box)
			Fnd_Dlg_SetText(Fnd_Gen_GetString("Fnd_Rec"; "ModError"; String(Error)))
			Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
			Fnd_Dlg_Display
		End if 
		
		SET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
		If ($wasReadOnly_b)
			READ ONLY($table_ptr->)
		End if 
	End if 
End if 
