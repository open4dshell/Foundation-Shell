//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: Request2 (message{; default{; icon{; OK bttn; Cancel bttn{; title}}}}) --> Text

// Allows an older Foundation based database to use the new Fnd_Dlg routines.
// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $message_t : Text : The message to display
//   $inDefault_t : Text : The default response
//   $inIcon_i : Longint : The icon - 0, 1 or 2 (optional)
//   $inBttn1_t : Text : The OK button text (optional)
//   $inBttn2_t : Text : The Cancel button text (optional)
//   $inTitle_t : Text : The window title (optional)

// Returns: 
//   $enteredText_t : Text : The user's response

// Created by Dave Batton on Jul 13, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($message_t : Text; $inDefault_t : Text; $inIcon_i : Integer; $inBttn1_t : Text; $inBttn2_t : Text; $inTitle_t : Text)->$enteredText_t : Text

var $bttn1_t; $bttn2_t : Text

Fnd_Cmpt_Init

Fnd_Dlg_SetText($message_t)

If (Count parameters>=2)
	Fnd_Dlg_SetRequest($inDefault_t)
End if 

Case of 
	: (Count parameters<3)
	: ($inIcon_i=0)  // Stop icon
		Fnd_Dlg_SetIcon(3)
	: ($inIcon_i=1)  // Warn icon
		Fnd_Dlg_SetIcon(2)
	: ($inIcon_i=2)  // Note icon
		Fnd_Dlg_SetIcon(1)
End case 

$bttn1_t:="*"
$bttn2_t:="*"
If (Count parameters>=5)
	If ($inBttn1_t#"")
		$bttn1_t:=$inBttn1_t
	End if 
	If ($inBttn2_t#"")
		$bttn2_t:=$inBttn2_t
	End if 
End if 
Fnd_Dlg_SetButtons($bttn1_t; $bttn2_t)

If (Count parameters>=6)
	Fnd_Wnd_Title($inTitle_t)
End if 

If (Fnd_Cmpt_GetBooleanValue("gCenterWind"))
	Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)
End if 

Fnd_Dlg_Display

Fnd_Cmpt_SetBooleanValue("gCenterWind"; False)
Fnd_Cmpt_SetBooleanValue("gUpperWind"; False)
Fnd_Cmpt_SetBooleanValue("gSafetyOn"; False)

$enteredText_t:=Fnd_Dlg_GetRequest

