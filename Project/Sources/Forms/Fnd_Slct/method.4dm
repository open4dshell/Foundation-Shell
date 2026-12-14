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
		Fnd_Slct_FillLastColumn
End case

Fnd_Gen_FormMethod
