//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_InputFormClose --> Boolean

// Called from the Fnd_IO_InputFormMethod when the user clicks the close box
//   or quits the database.  Basically we need to ask the user if the record
//   should be saved if it has been modified.
// Returns True if the window gets closed.

// Access: Private

// Parameters: None

// Returns:
//   $closed_b : Boolean : True if the window will be closed.

// Created by Dave Batton on Sep 8, 2003
// Modified by Dave Batton on Mar 20, 2004
//   Localized the Save Changes dialog.
//   Removed the Boolean value returned by this method. It wasn't used anyway.
//   This method now calls the Fnd_Gen_CancelQuit and Fnd_Wnd_CancelCloseAll
//      if the user clicks Cancel.
// Modified by Dave Batton on Aug 23, 2004
//   No longer checks to make sure the Fnd_Wnd component is installed before
//      calling Fnd_Wnd_CancelCloseAll, since the component is required.
// Modified by Dave Batton on Nov 3, 2004
//   Added support for the new Fnd_aa_IO_InputFormButton hook.
// Modified by Dave Batton on Jan 15, 2005
//   Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition.
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by: Walt Nelson (2/2/11)
//  When user clicked close box, OK variable was set from 2 to 1 when EXECUTE METHOD ran
//  Fnd_Hook_IO_InputFormButton, cannot rely on value in OK variable
// Modified by: Walt Nelson (6/22/11) - added Ken Spence and Guy Algot's changes for On Close action
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$closed_b : Boolean

var $allow_b : Boolean
var $saveCancelDialog_i : Integer

$closed_b:=True  // Assume we're going to close the window.

If (Modified record(Current form table->))
	// Wait until this process is frontmost.
	If (Current process#Frontmost process(*))
		BRING TO FRONT(Current process)
	End if 
	While (Current process#Frontmost process(*))
		DELAY PROCESS(Current process; 5)
	End while 
	
	BEEP
	Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
	Fnd_Dlg_SetText(Fnd_Loc_GetString("Fnd_IO"; "SaveChangesMsg1"); Fnd_Loc_GetString("Fnd_IO"; "SaveChangesMsg2"))
	Fnd_Dlg_SetButtons("*"; "*"; "*")
	Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
	$saveCancelDialog_i:=Fnd_Dlg_Display
	
	$allow_b:=True
	//If (Fnd_DoesMethodExist ("Fnd_Hook_IO_InputFormButton")=1)
	//EXECUTE METHOD("Fnd_Hook_IO_InputFormButton";$allow_b;"save")
	//End if 
	
	Case of 
		: ($saveCancelDialog_i=1)  // Save
			If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_InputFormButton")=1)  // Modified by: Walt Nelson (6/22/11)
				EXECUTE METHOD("Fnd_Hook_IO_InputFormButton"; $allow_b; "save_close")
			End if   // Modified by: Walt Nelson (6/22/11)
			If ($allow_b)
				If (Bool(Fnd.IO.inRecordDialog_b))  // DIALOG does not save, and On Validate never fires under it
					Fnd_IO_CallOnValidate
					SAVE RECORD(Current form table->)
				End if 
				ACCEPT
			End if 
		: ($saveCancelDialog_i=2)  // Don't Save
			If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_InputFormButton")=1)  // Modified by: Walt Nelson (6/22/11)
				EXECUTE METHOD("Fnd_Hook_IO_InputFormButton"; $allow_b; "cancel_close")
			End if   // Modified by: Walt Nelson (6/22/11)
			If ($allow_b)  // DB041103 - Added.
				CANCEL
			End if 
		Else   // Cancel
			Fnd_Gen_CancelQuit
			Fnd_Wnd_CancelCloseAll  // DB040823
			$closed_b:=False
	End case 
	
Else 
	CANCEL
End if 

