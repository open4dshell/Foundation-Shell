//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_Alert (message{; OK button title}) --> Longint

// Replaces 4D's ALERT command.

// Access: Shared

// Parameters: 
//   $message_t : Text : The message to display
//   $inOkButtonTitle_t : Text : The OK button text (optional)

// Returns:
//   $buttonClicked_i : Longint : 1 (always)

// Created by Dave Batton on Jul 13, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Removed the redundant call to Fnd_Dlg_Reset.
// Modified by Dave Batton on May 15, 2005
//   Removed the setting of the icon. It will now default to the icon set in Fnd_Dlg_Init.
// Modified by wwn (07/02/09) v11 DIALOG cannot be executed during the draw of a list.
//   DIALOG is called by Fnd_Dlg_FormAlert further down the chain4
// Foundation 6 version by Wayne Stewart on 2021-03-26
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($message_t : Text; $inOkButtonTitle_t : Text)->$buttonClicked_i : Integer

If (Form event code#On Display Detail)  // do the original Fnd_Dlg_Alert
	
	Fnd_Dlg_SetText($message_t)
	
	If (Count parameters=2)
		Fnd_Dlg_SetButtons($inOkButtonTitle_t)
	End if 
	
	$buttonClicked_i:=Fnd_Dlg_Display
Else 
	//ALERT($1)  ` Alert cannot be executed during the draw of a list.
	$buttonClicked_i:=OK
End if 
