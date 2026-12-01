//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_SaveFailed ($list_t : Text; $entity_e : Object; $status_o : Object)

// What an included list does when a row's save, add or delete fails: passes it to the
//   list's onSaveError callback, or with none shows an alert giving the status's reason.
//   Then the row is read again from disk, so what was typed goes, and the list reloads.
//   There is no automatic merge on a stamp conflict.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $entity_e : Object : The child
//   $status_o : Object : What .save() or .drop() returned

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text; $entity_e : Object; $status_o : Object)

var $reason_t; $callback_t : Text
var $state_o : Object

$state_o:=Fnd_Incl_List($list_t)

If ($state_o#Null)
	$callback_t:=String($state_o.options.onSaveError)

	If ($callback_t#"")
		Fnd_Incl_Callback($callback_t; New object("entity"; $entity_e; "status"; $status_o; "list"; $state_o))

	Else
		$reason_t:=String($status_o.statusText)
		If (Value type($status_o.errors)=Is collection)
			If (($status_o.errors.length>0) && (String($status_o.errors[0].message)#$reason_t))
				$reason_t:=$reason_t+Char(Carriage return)+String($status_o.errors[0].message)
			End if
		End if
		Fnd_Dlg_Alert($reason_t)
	End if

	If (Not($entity_e.isNew()))
		$entity_e.reload()
	End if
	Fnd_Incl_Load($list_t)
End if
