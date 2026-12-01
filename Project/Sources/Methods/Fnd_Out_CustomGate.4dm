//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_CustomGate ($action_t : Text) --> $status_o : Object

// Is this View Options action allowed? "addFormula", "editFormula",
//   "changeFormula", "removeFormula" and "formulaBox" change custom columns,
//   so with Fnd_Out_CustomAllowed False they are refused, silently: the
//   status says why and nothing is shown. Any other action passes.

// Access: Private

// Parameters:
//   $action_t : Text : The Fnd_Out_ViewOptionsApply action

// Returns:
//   $status_o : Object : success, and error when refused ("custom columns are off")

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($action_t : Text)->$status_o : Object

var $changes_c : Collection

$status_o:=New object("success"; True)
$changes_c:=New collection("addFormula"; "editFormula"; "changeFormula"; "removeFormula"; "formulaBox")

If ($changes_c.indexOf($action_t)>=0) && (Not(Fnd_Out_CustomAllowed()))
	$status_o:=New object("success"; False; "error"; "custom columns are off")
End if
