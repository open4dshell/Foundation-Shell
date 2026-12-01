//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_Callback ($method_t : Text; $info_o : Object) --> $go_b : Boolean

// Calls one of an included list's host callbacks (onCellChange, onAddRow, onDeleteRow,
//   onSaveError) with its one object, and returns what it returns: False stops the action.
//   No method named gives True. A method that is not a shared host method gives a bug
//   alert, once, and True, as though none were named.

// The host method is declared #DECLARE($info_o : Object)->$go_b : Boolean.

// Access: Private

// Parameters:
//   $method_t : Text : The host method's name, or ""
//   $info_o : Object : What it is passed

// Returns:
//   $go_b : Boolean : False when the callback refuses

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($method_t : Text; $info_o : Object)->$go_b : Boolean

$go_b:=True

If ($method_t#"")
	If (Fnd.Incl.callable=Null)
		Fnd.Incl.callable:=New object  // Fnd_Gen_CanCallHostMethod is not thread safe: asked once per name
	End if

	If (Fnd.Incl.callable[$method_t]=Null)
		Fnd.Incl.callable[$method_t]:=Fnd_Gen_CanCallHostMethod($method_t)
		If (Not(Fnd.Incl.callable[$method_t]))
			Fnd_Gen_BugAlert("Fnd_Incl_Callback"; "The included list's callback "+$method_t+" is not a host method shared with components.")
		End if
	End if

	If (Fnd.Incl.callable[$method_t])
		EXECUTE METHOD($method_t; $go_b; $info_o)
	End if
End if
