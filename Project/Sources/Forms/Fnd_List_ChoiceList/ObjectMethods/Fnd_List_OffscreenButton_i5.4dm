
// ----------------------------------------------------
// Object Method: Fnd_List_ChoiceList.Fnd_List_OffscreenButton_i

// Created by Dave Batton on Oct 16, 2007
// ----------------------------------------------------

Case of 
	: (Form event code=On Clicked)
		If (Not(Is Windows))
			CANCEL
		End if 
End case 

