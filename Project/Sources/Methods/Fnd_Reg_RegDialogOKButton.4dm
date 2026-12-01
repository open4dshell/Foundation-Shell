//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_RegDialogOKButton

// We call this from a protected method because a public form can't
//   call private methods.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Aug 16, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of 
	: (Form event code=On Clicked)
		//EXECUTE METHOD("Fnd_Host_ExecuteFormula";*;"$2->:=Fnd_Reg_UserName_t";->◊Fnd_Reg_UserName_t)
		//EXECUTE METHOD("Fnd_Host_ExecuteFormula";*;"$2->:=Fnd_Reg_UnlockCode_t";->◊Fnd_Reg_UnlockCode_t)
		
		// Fnd_Reg_RegDialog form is part of Foundation component, no need for above 2 lines wwn 091209
		Case of 
			: (Form.UserName_t="")
				Fnd_Reg_Alert(Fnd_Gen_GetString("Fnd_Reg"; "NoUserName"))
				
			: (Form.UnlockCode_t="")
				GOTO OBJECT(*; "Fnd_Reg_UnlockCode_t")
				Fnd_Reg_Alert(Fnd_Gen_GetString("Fnd_Reg"; "NoUnlockCode"))
				
			Else 
				Fnd_Reg_Register(String(Fnd.Reg.dialogFeatureCode); Form.UnlockCode_t; Form.UserName_t)
				
				Case of 
					: (OK=1)
						Fnd_Reg_Alert(Fnd_Gen_GetString("Fnd_Reg"; "RegistrationSuccessful"))
						ACCEPT
						
					: (Error=18901)
						Fnd_Reg_Alert(Fnd_Gen_GetString("Fnd_Reg"; "InvalidUnlockCode"))
						
					Else 
						Fnd_Reg_Alert(Fnd_Gen_GetString("Fnd_Reg"; "UnexpectedError"))
				End case 
		End case 
End case 