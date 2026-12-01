//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Dlg

// Unit tests for Fnd_Dlg: the click-to-copy setting (FND-95). No dialog is
//   opened, so the click itself is not tested here.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10
// ----------------------------------------------------

var $saved_b : Boolean

Fnd_Dlg_Init
$saved_b:=Bool(Storage.Fnd.Dlg.ClickToCopy_b)

//MARK:- Fnd_Dlg_SetClickToCopy: on
Fnd_Dlg_SetClickToCopy(True)
Fnd_Test_Assert(Value type(Storage.Fnd.Dlg.ClickToCopy_b)=Is boolean; "ClickToCopy_b should be a boolean")
Fnd_Test_Assert(Storage.Fnd.Dlg.ClickToCopy_b; "click-to-copy should be on after Fnd_Dlg_SetClickToCopy(True)")

//MARK:- off
Fnd_Dlg_SetClickToCopy(False)
Fnd_Test_Assert(Not(Storage.Fnd.Dlg.ClickToCopy_b); "click-to-copy should be off after Fnd_Dlg_SetClickToCopy(False)")

//MARK:- the setting outlives an alert's reset of Fnd.Dlg
Fnd_Dlg_SetClickToCopy(True)
Fnd.Dlg:=Null
Fnd_Dlg_Init
Fnd_Test_Assert(Storage.Fnd.Dlg.ClickToCopy_b; "click-to-copy should still be on after Fnd.Dlg is rebuilt")

//MARK:- done
Fnd_Dlg_SetClickToCopy($saved_b)
Fnd_Test_End
