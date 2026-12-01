// ----------------------------------------------------

// Object Method: Fnd_Reg_OKButton_i


// Created by Dave Batton on Jul 31, 2003

// ----------------------------------------------------


Case of 
	: (Form event code=On Clicked)
		Form.okClicked_b:=True  // The button used to set its own variable to 1 here; Fnd_Reg_RegistrationDialog reads this.
		Fnd_Reg_RegDialogOKButton
End case 
