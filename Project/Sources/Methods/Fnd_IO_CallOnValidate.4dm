//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_CallOnValidate ({->table; form name})

// Runs the host's Fnd_Hook_IO_OnValidate, if the host has one. Call it when an input form's
//   record is about to be saved: from On Validate, or just before Foundation saves the record
//   of a form opened with DIALOG. With no parameters from inside the form, or naming the table
//   and form once the form has closed.

// Access: Private

// Parameters:
//   $table_ptr : Pointer : The form's table, nil for a project form (optional; the current form's when omitted)
//   $formName_t : Text : The form's name (optional; the current form's when omitted)

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $formName_t : Text)

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_OnValidate")=1)
	If (Count parameters>=2)
		EXECUTE METHOD("Fnd_Hook_IO_OnValidate"; *; $table_ptr; $formName_t)
	Else
		EXECUTE METHOD("Fnd_Hook_IO_OnValidate"; *; Current form table; Current form name)
	End if
End if
