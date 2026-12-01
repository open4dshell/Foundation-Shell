//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_RegDialogFormMethod

// We call this from a protected method because a public form can't
//   call private methods.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Aug 16, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of 
	: (Form event code=On Load)
		// Set the window title and main message.
		SET WINDOW TITLE(Fnd_Gen_GetString("Fnd_Reg"; "RegWindowTitle"))
		
		//If (Fnd_Gen_ComponentAvailable("Fnd_Menu"))
		//EXECUTE METHOD("Fnd_Menu_DisableAll"; *)
		//End if 
		
		Fnd_Menu_DisableAll
		
		Form.Message1_t:=Fnd_Gen_GetString("Fnd_Reg"; "RegMessage"; Fnd_Reg_FeatureName(String(Fnd.Reg.dialogFeatureCode)))
		
		// Set the field label texts.
		Form.Label1_t:=Fnd_Gen_GetString("Fnd_Reg"; "RegUserNameLabel")
		Form.Label2_t:=Fnd_Gen_GetString("Fnd_Reg"; "RegUnlockCodeLabel")
		
		//If (Fnd_Gen_ComponentAvailable("Fnd_Loc"))
		//EXECUTE METHOD("Fnd_Loc_FixLabelWidths"; *; ->Fnd_Reg_Label1_t; ->Fnd_Reg_UserName_t; ->Fnd_Reg_Label2_t; ->Fnd_Reg_UnlockCode_t)
		//End if 
		Fnd_Loc_FixLabelWidths("Fnd_Reg_Label1_t"; "Fnd_Reg_UserName_t"; "Fnd_Reg_Label2_t"; "Fnd_Reg_UnlockCode_t")
		
		// Set the default values for the fields.
		Form.UserName_t:=""
		Form.UnlockCode_t:=""
		
		// Set the button texts and move is necessary.
		Fnd_Gen_ButtonText("Fnd_Reg_OKButton_i"; Fnd_Gen_GetString("Fnd_Reg"; "RegOKButton"); Align right; "Fnd_Reg_CancelButton_i")
		Fnd_Gen_ButtonText("Fnd_Reg_CancelButton_i"; Fnd_Gen_GetString("Fnd_Reg"; "RegCancelButton"); Align right)
		
		Fnd.Reg.buyNowURL:=Fnd_Reg_BuyNowURL(String(Fnd.Reg.dialogFeatureCode))
		If (String(Fnd.Reg.buyNowURL)="")
			OBJECT SET VISIBLE(*; "Fnd_Reg_BuyNowButton_i"; False)
		Else 
			Fnd_Gen_ButtonText("Fnd_Reg_BuyNowButton_i"; Fnd_Gen_GetString("Fnd_Reg"; "RegBuyNowButton"); Align left)
		End if 
End case 

Fnd_Gen_FormMethod

