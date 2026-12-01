//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_Display --> Longint

// Displays the built dialog.
// Sets the OK variable.

// Access: Shared

// Parameters: None

// Returns:
//   $buttonClicked_i : Longint : 1 if OK is clicked, 0 if Cancel is clicked, 2 if the optional button is clicked

// Created by Dave Batton on Jul 4, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Changed the call to Fnd_Dlg_Reset to just setting the Fnd_Dlg_Initialized_b variable to False.
// Modified by Dave Batton on Jan 15, 2005
//   This routine new gets the window position from the Fnd_Wnd component rather than from a Fnd_Dlg process variable.
// Modified by Dave Batton on Sep 15, 2007
//   Updated for 4D v11 SQL.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$buttonClicked_i : Integer

var $ok_i : Integer
var $formula_t; $requestValue_t : Text

Fnd_Dlg_Init
Fnd_Dlg_FormAlert

// So the settings get reset to the default values.
//   The entered value is carried across, because Fnd_Dlg_GetRequest reads it afterwards.
$requestValue_t:=Fnd.Dlg.RequestValue_t
Fnd.Dlg:=Null
Fnd_Dlg_Init
Fnd.Dlg.RequestValue_t:=$requestValue_t

// Set the value of the OK variable in the host database to match the
//   value of the OK variable in this component.
If (Fnd_Shell_DoesMethodExist("Fnd_Host_ExecuteFormula")=1)
	$ok_i:=OK  // EXECUTE METHOD will change the value of the OK variable!
	$formula_t:="OK:="+String(OK)
	EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; $formula_t)
	OK:=$ok_i
End if 

$buttonClicked_i:=OK