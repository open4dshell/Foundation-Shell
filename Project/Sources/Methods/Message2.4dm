//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: Message2 (message text{; window title})

// Allows an older Foundation based database to use the new Fnd_Dlg routines.

// Access: Shared

// Parameters: 
//   $messageText_t : Text : The message to display
//   $inWindowTitle_t : Text : The window title (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 26, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($messageText_t : Text; $inWindowTitle_t : Text)

Fnd_Cmpt_Init

Fnd_Dlg_SetText($messageText_t)

If (Count parameters>=2)
	Fnd_Wnd_Title($inWindowTitle_t)
End if 

Fnd_Dlg_MessageOpen