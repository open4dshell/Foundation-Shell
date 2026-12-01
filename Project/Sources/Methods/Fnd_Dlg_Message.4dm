//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_Message (message text)

// Displays a message window.   Stays open until it's called again with a blank string.
// Designed to be a replacement for 4D's MESSAGE command.

// See also: 4D's own Progress component (Progress New, Progress SET PROGRESS,
//   Progress QUIT), which is the better choice for new code; Fnd_Dlg_Message
//   stays for hosts that already call it.

// Access: Shared

// Parameters: 
//   $message_t : Text : The message to display

// Returns: Nothing

// Created by Dave Batton on Jul 25, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($message_t : Text)

Fnd_Dlg_Init

If ($message_t#"")
	Fnd_Dlg_SetText($message_t)
	Fnd_Dlg_MessageOpen
Else 
	Fnd_Dlg_MessageClose
End if 
