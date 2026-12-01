//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_FixButtonTexts

// Convert "*" in the button texts to local strings.
// Do this just before displaying the dialog, since they get cleared after that.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 26, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

If ((Fnd.Dlg.Button1_t="") | (Fnd.Dlg.Button1_t="*"))
	If ((Fnd.Dlg.Button1_t="*") & (Fnd.Dlg.Button3_t="*"))  // If this is Don't Save, make OK into Save.
		Fnd.Dlg.Button1_t:=Fnd_Gen_GetString("Fnd_Gen"; "Save")
	Else 
		Fnd.Dlg.Button1_t:=Fnd_Gen_GetString("Fnd_Gen"; "OK")
	End if 
End if 

If (Fnd.Dlg.Button2_t="*")
	Fnd.Dlg.Button2_t:=Fnd_Gen_GetString("Fnd_Gen"; "Cancel")
End if 

If (Fnd.Dlg.Button3_t="*")
	Fnd.Dlg.Button3_t:=Fnd_Gen_GetString("Fnd_Gen"; "DontSave")
End if 
