// ----------------------------------------------------
// Form Method: [Fnd_Dlg].Fnd_Dlg_MessageDialog

// Created by Dave Batton on Jul 25, 2003
// Modified by Dave Batton on Mar 21, 2005
//   Now calls the Fnd_Gen_QuitNow function to see if we're trying to quit 4D.
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $cancelButton_t : Text

Case of 
	: ((Storage.Fnd.Dlg.MessageClose_b) || (Fnd_Gen_QuitNow))  // DB050321
		CANCEL
		
		
	: (Form event code=On Load)
		SET WINDOW TITLE(Storage.Fnd.Dlg.WindowTitle_t)
		
		Form.MessageText_t:=Storage.Fnd.Dlg.MessageText_t
		
		// Hide the progress indicator if it's not being used.
		If ((Storage.Fnd.Dlg.ProgFrom_i=0) & (Storage.Fnd.Dlg.ProgTo_i=0))
			OBJECT SET VISIBLE(*; "Fnd_Dlg_ProgThermo_i"; False)
			OBJECT MOVE(*; "Fnd_Dlg_CancelButton_i"; 0; Form.ProgBarHeightAdjust_i)  // This number is also used in the Fnd_Dlg_MessageOpen2 method.
		Else 
			// Move the progress bar down if we have more than one line of text.  See Fnd_Dlg_MessageOpen2.
			OBJECT MOVE(*; "Fnd_Dlg_ProgThermo_i"; 0; Form.TextHeightAdjust_i)
		End if 
		
		
		$cancelButton_t:=Storage.Fnd.Dlg.CancelButton_t
		If ($cancelButton_t="")
			OBJECT SET VISIBLE(*; "Fnd_Dlg_CancelButton_i"; False)
			OBJECT SET ENABLED(*; "Fnd_Dlg_EscapeButton_i"; False)
		Else 
			Case of 
				: ($cancelButton_t="*")
					$cancelButton_t:=Fnd_Gen_GetString("Fnd_Gen"; "Stop")
				: ($cancelButton_t="**")
					$cancelButton_t:=Fnd_Gen_GetString("Fnd_Gen"; "Cancel")
			End case 
			
			Use (Storage.Fnd.Dlg)
				Storage.Fnd.Dlg.CancelButton_t:=$cancelButton_t
			End use 
			
			// Move the button down if we have more than one line of text.  See Fnd_Dlg_MessageOpen2.
			OBJECT MOVE(*; "Fnd_Dlg_CancelButton_i"; 0; Form.TextHeightAdjust_i)
			Fnd_Gen_ButtonText("Fnd_Dlg_CancelButton_i"; $cancelButton_t; Align center)
			
			// Disable the Cancel button to indicate the process can't be stopped.
			If (Not(Storage.Fnd.Dlg.CanBeCancelled_b))
				OBJECT SET ENABLED(*; "Fnd_Dlg_CancelButton_i"; False)
				OBJECT SET ENABLED(*; "Fnd_Dlg_EscapeButton_i"; False)
			End if 
		End if 
		
		
		// Load a menu bar if the user specified one.
		If (Storage.Fnd.Dlg.MenuBarName_t#"")
			SET MENU BAR(Storage.Fnd.Dlg.MenuBarName_t)
		End if 
		
		
	: (Form event code=On Outside Call)
		Form.MessageText_t:=Storage.Fnd.Dlg.MessageText_t
		Form.ProgThermo_i:=Storage.Fnd.Dlg.ProgPercent_r*300  // The indicator is 300 pixels wide.
End case 
