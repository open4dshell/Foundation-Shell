//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_Cancel

// Signals the Startup dialog to close.

// Sets Form.CloseRequested, then cancels only once the dialog's minimum display
//   time has elapsed — so a startup screen cannot be dismissed before it has
//   been on screen long enough to read. A request arriving earlier sets the flag
//   and leaves the dialog to close itself.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (2019-10-29)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

If (Form#Null)
	Form.CloseRequested:=True
	
	If ((Tickcount>Form.Art_SoonestCloseTime) & (Form.CloseRequested))
		CANCEL
	End if 
	
End if 
