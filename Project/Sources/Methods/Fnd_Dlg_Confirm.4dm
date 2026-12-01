//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_Confirm (message{; OK bttn{; Cancel bttn}}) --> Longint

// A replacement for 4D's CONFIRM command.

// Access: Shared

// Parameters: 
//   $inMessage_t : Text : The message to display
//   $inOkBttn_t : Text : The OK button text (optional)
//   $inCancelBttn_t : Text : The Cancel button text (optional)

// Returns: 
//   $buttonClicked_i : Longint : 1 if OK is clicked, 0 if Cancel is clicked

// Created by Dave Batton on Jul 13, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Removed the redundant call to Fnd_Dlg_Reset.
// Modified by Dave Batton on May 15, 2005
//   Removed the setting of the icon. It will now default to the icon set in Fnd_Dlg_Init.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inMessage_t : Text; $inOkBttn_t : Text; $inCancelBttn_t : Text)->$buttonClicked_i : Integer

Fnd_Dlg_Init

Fnd_Dlg_SetText($inMessage_t; Fnd.Dlg.Text2_t)  // So we don't change Text2_t if it was previously set by calling Fnd_Dlg_SetText.

Case of 
	: (Count parameters=1)
		Fnd_Dlg_SetButtons("*"; "*")
	: (Count parameters=2)
		Fnd_Dlg_SetButtons($inOkBttn_t; "*")
	: (Count parameters>=3)
		Fnd_Dlg_SetButtons($inOkBttn_t; $inCancelBttn_t)
End case 

$buttonClicked_i:=Fnd_Dlg_Display