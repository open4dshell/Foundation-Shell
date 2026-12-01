//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_EditRow ($list_t : Text)

// What an included list's Edit button does: opens the row under the cursor, or the first
//   highlighted row, as a double-click does. Nothing happens when no row is highlighted or
//   the list's rows do not open.

// Access: Shared

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $state_o; $entity_e : Object

Fnd_Incl_Init

If ((Not(Fnd_Incl_InSubform($list_t))) && (Fnd_Incl_List($list_t)#Null))
	EXECUTE METHOD IN SUBFORM($list_t; "Fnd_Incl_EditRow"; *; $list_t)  // Called on the input form: the list is in its subform

Else
	$state_o:=Fnd_Incl_List($list_t)

	If ($state_o=Null)
		Fnd_Gen_BugAlert("Fnd_Incl_EditRow"; "No included list named "+$list_t+" is attached on this form.")

	Else
		$entity_e:=$state_o.currentItem

		If ($entity_e=Null)
			If ($state_o.highlighted#Null)
				If ($state_o.highlighted.length>0)
					$entity_e:=$state_o.highlighted.first()
				End if
			End if
		End if

		Fnd_Incl_OpenRow($list_t; $entity_e)
	End if
End if
