//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_SaveEntity ($entity_e : Object {; $drop_b : Boolean}) --> $status_o : Object

// Saves an included list's row, or with True deletes it, and returns the status object
//   .save() or .drop() returns. An error the database raises instead (a mandatory field
//   or a primary key left empty, a unique value repeated) gives a status too, success
//   False, with the error's text, rather than a 4D error dialog.

// Access: Private

// Parameters:
//   $entity_e : Object : The row's entity
//   $drop_b : Boolean : True to delete it (optional)

// Returns:
//   $status_o : Object : success, statusText and errors, as ORDA gives them

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($entity_e : Object; $drop_b : Boolean)->$status_o : Object

var $handler_t : Text

Fnd_Incl_Init
Fnd.Incl.saveErrors:=Null  // Set by Fnd_Incl_SaveError if the save raises

$handler_t:=Method called on error
ON ERR CALL("Fnd_Incl_SaveError")
If ((Count parameters>=2) && $drop_b)
	$status_o:=$entity_e.drop()
Else
	$status_o:=$entity_e.save()
End if
ON ERR CALL($handler_t)

If ((Fnd.Incl.saveErrors#Null) | ($status_o=Null))
	$status_o:=New object("success"; False; "statusText"; ""; "errors"; New collection)
	If (Fnd.Incl.saveErrors#Null)
		$status_o.errors:=Fnd.Incl.saveErrors
		If (Fnd.Incl.saveErrors.length>0)
			$status_o.statusText:=String(Fnd.Incl.saveErrors[0].message)
		End if
	End if
End if
