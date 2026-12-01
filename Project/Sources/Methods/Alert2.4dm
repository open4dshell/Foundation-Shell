//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: Alert2 (message{; icon{; OK bttn{; window title}})

// Allows an older Foundation based database to use the new Fnd_Dlg routines.
// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $message_t : Text : The message to display
//   $icon_i : Longint : The icon - 0, 1 or 2 (optional)
//   $bttn1_t : Text : The OK button text (optional)
//   $windowTitle_t : Text : The window title (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 13, 2003
// WBS 1 NOV 2024: 21 LTS Project
// ----------------------------------------------------

#DECLARE($message_t : Text; $icon_i : Integer; $bttn1_t : Text; $windowTitle_t : Text)

Fnd_Cmpt_Init

Fnd_Dlg_SetText($message_t)

Case of 
	: (Count parameters<2)
	: ($icon_i=0)  // Stop icon
		Fnd_Dlg_SetIcon(Fnd_Dlg_StopIcon)
	: ($icon_i=1)  // Warn icon
		Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
	: ($icon_i=2)  // Note icon
		Fnd_Dlg_SetIcon(Fnd_Dlg_NoteIcon)
End case 


If (Count parameters<3) || ($bttn1_t#"")
	$bttn1_t:="*"
End if 
Fnd_Dlg_SetButtons($bttn1_t)

If (Count parameters>=4)
	Fnd_Wnd_Title($windowTitle_t)
End if 

If (Fnd_Cmpt_GetBooleanValue("gCenterWind"))
	Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)
End if 

BEEP

Fnd_Dlg_Display

Fnd_Cmpt_SetBooleanValue("gCenterWind"; False)
Fnd_Cmpt_SetBooleanValue("gUpperWind"; False)
