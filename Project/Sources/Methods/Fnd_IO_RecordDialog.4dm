//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_RecordDialog (->table; new record {; values})

// Shows the table's input form with DIALOG in the current window, in place of
//   MODIFY RECORD or ADD RECORD. Sets OK as those commands do.

// Access: Private

// Parameters:
//   $table_ptr : Pointer : The table whose input form is shown
//   $new_b : Boolean : True to add a record, False to modify the current one
//   $values_c : Collection : Field values for a new record, each {field: number; value} (optional)

// Created by Wayne Stewart (Claude) (2026-11-27)
// Wayne Stewart, 2026-12-22 - shows the form object set with Fnd_IO_InputFormName, when there is one
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $new_b : Boolean; $values_c : Collection)

var $wasInDialog_b : Boolean
var $move_t : Text
var $form_o; $value_o : Object
var $ok_i : Integer

// DIALOG does none of the record handling that MODIFY RECORD does, so it is done here
//   and in the form (Fnd_IO_InputFormObjectMethod, Fnd_IO_InputFormClose):
//   - the form saves the record before it accepts, calling Fnd_Hook_IO_OnValidate first,
//     as On Validate never fires under DIALOG; anything still unsaved after an accept is
//     saved here, and the record is reloaded after a cancel;
//   - the navigation buttons, whose standard actions do nothing under DIALOG, accept the
//     dialog and leave their move in Fnd.IO.dialogMove; the form is then shown again for
//     the next record, so On Load still runs for every record.
// One form data object serves the whole visit, so Form survives navigation.

$wasInDialog_b:=Bool(Fnd.IO.inRecordDialog_b)  // True when a record dialog is already open in this process
Fnd.IO.inRecordDialog_b:=True
$form_o:=New object

Repeat 
	Fnd.IO.dialogMove:=""
	
	If ($new_b)
		CREATE RECORD($table_ptr->)
		If ((Count parameters>=3) && ($values_c#Null))  // Fnd_Incl_AddRow: the link to the parent
			For each ($value_o; $values_c)
				Field(Table($table_ptr); $value_o.field)->:=$value_o.value
			End for each 
		End if 
		
	Else 
		// MODIFY RECORD loads the current record itself; DIALOG shows whatever is loaded. A record
		//   opened in the list's own window arrives unloaded (Fnd_IO_DisplayRecord unloads it).
		LOAD RECORD($table_ptr->)
	End if 
	
	$form_o.tableName:=Fnd_VS_TableName(Fnd_Gen_CurrentTable)
	$form_o.processID:=Current process
	$form_o.listWindow:=Num(Fnd.IO.listWindow)
	
	Fnd_IO_InputFormDialog($table_ptr; $form_o)
	$ok_i:=OK
	$move_t:=Fnd.IO.dialogMove
	
	If ($ok_i=1)
		// Foundation's own buttons have saved already. Anything still unsaved here was accepted
		//   by the host's code or a button of its own, so the hook has not run yet.
		If ((Is new record($table_ptr->)) || (Modified record($table_ptr->)))
			Fnd_IO_CallOnValidate($table_ptr; Fnd.IO.InputFormName_t)
			SAVE RECORD($table_ptr->)
		End if 
		
	Else 
		UNLOAD RECORD($table_ptr->)  // Discards what was typed
		If (Not($new_b))
			LOAD RECORD($table_ptr->)
		End if 
	End if 
	
	Case of 
		: ($move_t="first")
			FIRST RECORD($table_ptr->)
			
		: ($move_t="previous")
			PREVIOUS RECORD($table_ptr->)
			If (Before selection($table_ptr->))
				FIRST RECORD($table_ptr->)
			End if 
			
		: ($move_t="next")
			NEXT RECORD($table_ptr->)
			If (End selection($table_ptr->))
				LAST RECORD($table_ptr->)
			End if 
			
		: ($move_t="last")
			LAST RECORD($table_ptr->)
	End case 
	
Until ($move_t="")

Fnd.IO.inRecordDialog_b:=$wasInDialog_b
OK:=$ok_i
