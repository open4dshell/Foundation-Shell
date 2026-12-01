//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Prnt","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Prnt_Alert (message)

// Displays an alert message. Uses the Foundation Dialog module alert if available.

// Access: Private

// Parameters: 
//   $message_t : Text : The alert message text

// Returns: Nothing

// Created by Dave Batton on Oct 13, 2007
// [1] Modified by: John Craig (1/7/10) changed Fnd_Wnd_SetPosition to Fnd_Wnd_Position
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

//If (Fnd_Gen_ComponentAvailable("Fnd_Dlg"))
//EXECUTE METHOD("Fnd_Wnd_Position"; *; Fnd_Wnd_MacOSXSheet)  // [1]
//EXECUTE METHOD("Fnd_Dlg_Alert"; *; $message_t)
//Else 
//ALERT($message_t)
//End if 

#DECLARE($message_t : Text)

Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
Fnd_Dlg_Alert($message_t)