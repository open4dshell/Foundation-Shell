//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: YesNoCancel (message{; window title}) --> Text

// Allows an older Foundation based database to use the new Fnd_Dlg routines.
// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $message_t : Text : The message to display
//   $5 : Text : The window title (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 13, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($message_t : Text; $inWindowTitle_t : Text)->$buttonClicked_t : Text

Fnd_Dlg_SetText($message_t)
Fnd_Dlg_SetIcon(2)  // Warn icon.
Fnd_Dlg_SetButtons("*"; "*"; "*")

If (Count parameters>=2)
	Fnd_Wnd_Title($inWindowTitle_t)
End if 

If (Fnd_Cmpt_GetBooleanValue("gCenterWind"))
	Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)  // Centered over window.
End if 

BEEP

Fnd_Dlg_Display

Fnd_Cmpt_SetBooleanValue("gCenterWind"; False)
Fnd_Cmpt_SetBooleanValue("gUpperWind"; False)
Fnd_Cmpt_SetBooleanValue("gSafetyOn"; False)

Case of 
	: (OK=1)
		$buttonClicked_t:="yes"
	: (OK=2)
		$buttonClicked_t:="no"
	Else 
		$buttonClicked_t:="cancel"
End case 
