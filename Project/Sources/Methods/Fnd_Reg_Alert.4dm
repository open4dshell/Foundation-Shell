//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_Alert (message)

// Displays an alert message. Uses the Foundation Dialog module alert if available.

// Access: Shared

// Parameters: 
//   $message_t : Text : The alert message text

// Returns: Nothing

// Created by Dave Batton on Jul 31, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($message_t : Text)

Fnd_Reg_Init

//If (Fnd_Gen_ComponentAvailable("Fnd_Dlg"))
//EXECUTE METHOD("Fnd_Wnd_Position"; *; Fnd_Wnd_MacOSXSheet)
//EXECUTE METHOD("Fnd_Dlg_Alert"; *; $message_t)
//Else 
//ALERT($message_t)
//End if 

Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
Fnd_Dlg_Alert($message_t)