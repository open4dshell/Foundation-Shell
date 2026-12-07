//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_LoadIDField (table number)

// Asks the host's Fnd_Hook_SqNo_SetIDField which field holds a table's ID, and keeps the
//   answer in Storage.Fnd.SqNo.idFields, as a field number keyed by table number. Keeps 0
//   if there is no hook or it has nothing to say about the table.

// Called through Fnd_Gen_RunCooperative: looking for the hook is not thread-safe, and the
//   hook itself may not be.

// Access: Private

// Parameters:
//   $tableNumber_t : Text : The table number

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

#DECLARE($tableNumber_t : Text)

var $hookField_ptr : Pointer
var $fieldNumber_i : Integer

Fnd_SqNo_InitStorage  // May be running in its own process

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_SqNo_SetIDField")=1)
	EXECUTE METHOD("Fnd_Hook_SqNo_SetIDField"; $hookField_ptr; Table(Num($tableNumber_t)))
	
	If (Not(Is nil pointer($hookField_ptr)))
		$fieldNumber_i:=Field($hookField_ptr)
	End if 
	
End if 

Use (Storage.Fnd.SqNo.idFields)
	Storage.Fnd.SqNo.idFields[$tableNumber_t]:=$fieldNumber_i
End use 
