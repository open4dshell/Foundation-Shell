//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_StartupDialogFormMethod

// Must be called from the startup dialog's form method, even
//   if a custom form is used.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Dec 21, 2003
// ----------------------------------------------------

Case of 
	: (Form event code=On Load)
		Form.MinSecondsOpen:=3
		Form.Art_SoonestCloseTime:=Tickcount+(Form.MinSecondsOpen*60)
		Form.CloseRequested:=False
		SET TIMER(60)
		
		
	: (Form event code=On Timer)
		Case of 
			: ((Tickcount>Form.Art_SoonestCloseTime) & (Form.CloseRequested))
				CANCEL
				
			: (Tickcount>(Form.Art_SoonestCloseTime+1800))  // Just in case, close after three minutes
				CANCEL
				
		End case 
		
End case 
