//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_InSubform ($list_t : Text) --> $in_b : Boolean

// True when the code is running in the named list's own subform, Fnd_Incl_List, whose
//   Form is the list's state; False on the input form around it. The shared Fnd_Incl
//   methods call it to know whether to do the work or pass it to the subform with
//   EXECUTE METHOD IN SUBFORM.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name

// Returns:
//   $in_b : Boolean : True in the list's subform

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text)->$in_b : Boolean

If (($list_t#"") && (Form#Null))
	$in_b:=(String(Form.list)=$list_t)
End if
