// ----------------------------------------------------
// Object Method: Fnd_Reg_BuyNowButton_i

// Created by Dave Batton on Aug 1, 2003
// ----------------------------------------------------

Case of 
	: (Form event code=On Load)
		Fnd_Reg_SetHostVars(->Fnd_Reg_FeatureName_t; ->Fnd_Reg_Message1_t; ->Fnd_Reg_Message2_t; ->Fnd_Reg_CountDown_t; ->Fnd_Reg_OKButton_i; ->Fnd_Reg_RegisterButton_i; ->Fnd_Reg_BuyNowButton_i)
		
		
	: (Form event code=On Clicked)
		Fnd_Reg_BuyNowButton
End case 
