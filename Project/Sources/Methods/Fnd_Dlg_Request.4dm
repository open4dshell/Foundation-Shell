//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_Request (msg{; default{; OK button{; Cancel button}}}) --> Text

// Displays a Request dialog.  Returns the user's response and sets the OK variable.
// Use Fnd_Dlg_GetRequest to find out what the user typed.

// Access: Shared

// Parameters: 
//   $msg_t : Text : The message to display
//   $inDefault_t : Text : The default response text (optional)
//   $inOkButton_t : Text : The OK button text (optional)
//   $inCancelButton_t : Text : The Cancel button text (optional)

// Returns: 
//   $enteredText_t : Text : Text user entered in Request dialog

// Created by Dave Batton on Jul 10, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Removed the call to Fnd_Dlg_Reset.  It was redundant.
// Modified by Walt Nelson on Nov 16, 2009 to actually return the text instead of the OK variable
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($msg_t : Text; $inDefault_t : Text; $inOkButton_t : Text; $inCancelButton_t : Text)->$enteredText_t : Text

var $bOK : Integer

Fnd_Dlg_Init

Fnd_Dlg_SetText($msg_t; "")

If (Count parameters>=2)
	Fnd_Dlg_SetRequest($inDefault_t)
Else 
	Fnd_Dlg_SetRequest
End if 

Case of 
	: (Count parameters<=2)
		Fnd_Dlg_SetButtons("*"; "*")
	: (Count parameters=3)
		Fnd_Dlg_SetButtons($inOkButton_t; "*")
	: (Count parameters>=4)
		Fnd_Dlg_SetButtons($inOkButton_t; $inCancelButton_t)
End case 

$bOK:=Fnd_Dlg_Display

If ($bOK=1)
	$enteredText_t:=Fnd_Dlg_GetRequest
Else 
	$enteredText_t:=""
End if 

