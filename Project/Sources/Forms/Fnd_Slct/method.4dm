// ----------------------------------------------------
// Form Method: Fnd_Slct

// The Select dialog (Fnd_Slct_Record). Its Form is made by Fnd_Slct_Record; the work is
//   done by the objects' own methods.

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

Case of
	: (Form event code=On Load)
		Fnd_Slct_OnLoad

	: (Form event code=On Resize)
		If (Bool(Form.fitted))  // Not the resizing that can come as the window opens
			Form.userResized:=True
		End if
		Fnd_Slct_FillLastColumn

	: (Form event code=On Timer)  // A pause in typing ends the type-ahead: see Fnd_Slct_TypeAhead
		Form.typeAhead:=""
		SET TIMER(0)
End case

Fnd_Gen_FormMethod
