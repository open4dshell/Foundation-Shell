//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_DeleteRow ($list_t : Text)

// What an included list's Delete button does, callable from code too. Asks once, through
//   Fnd_Dlg, to delete the highlighted rows (or, with none highlighted, the row under the
//   cursor). Then for each row calls the list's onDeleteRow, which can refuse it, and
//   deletes it. A failed delete goes to the list's onSaveError, or an alert. The list
//   reloads. Rows of a self-join are never deleted.

// Access: Shared

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $message_t : Text
var $state_o; $rows_es; $entity_e; $status_o : Object

Fnd_Incl_Init

If ((Not(Fnd_Incl_InSubform($list_t))) && (Fnd_Incl_List($list_t)#Null))
	EXECUTE METHOD IN SUBFORM($list_t; "Fnd_Incl_DeleteRow"; *; $list_t)  // Called on the input form: the list is in its subform

Else
	$state_o:=Fnd_Incl_List($list_t)

	If ($state_o=Null)
		Fnd_Gen_BugAlert("Fnd_Incl_DeleteRow"; "No included list named "+$list_t+" is attached on this form.")

	Else
		If ($state_o.highlighted#Null)
			If ($state_o.highlighted.length>0)
				$rows_es:=$state_o.highlighted
			End if
		End if
		If (($rows_es=Null) && ($state_o.currentItem#Null))
			$rows_es:=ds[$state_o.dataClass].newSelection()
			$rows_es.add($state_o.currentItem)
		End if

		If (($rows_es#Null) && (Not(Bool($state_o.selfJoin))))
			If ($rows_es.length=1)
				$message_t:=Fnd_Loc_GetString("Fnd_Rec"; "ConfirmDeleteOne")
			Else
				$message_t:=Fnd_Loc_GetString("Fnd_Rec"; "ConfirmDeleteMany"; String($rows_es.length))
			End if

			If (Fnd_Dlg_Confirm($message_t; Fnd_Loc_GetString("Fnd_IO"; "DeleteButton"))=1)
				For each ($entity_e; $rows_es)
					If (Fnd_Incl_Callback(String($state_o.options.onDeleteRow); New object("entity"; $entity_e; "list"; $state_o)))
						$status_o:=Fnd_Incl_SaveEntity($entity_e; True)
						If (Not($status_o.success))
							Fnd_Incl_SaveFailed($list_t; $entity_e; $status_o)
						End if
					End if
				End for each

				$state_o.highlighted:=Null
				Fnd_Incl_Load($list_t)
			End if
		End if
	End if
End if
