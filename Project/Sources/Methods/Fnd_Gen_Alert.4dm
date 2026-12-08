//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_Alert (message{; button text})

// Displays an alert message.  Uses the Foundation Dialog module alert if available.

// Access: Private

// Parameters: 
//   $message_t : Text : The alert message text
//   $button_t : Text : The button label (optional)

// Returns: Nothing

// Created by Dave Batton on Aug 20, 2003
// 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable call 
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------


#DECLARE($message_t : Text; $button_t : Text)

If (Count parameters>=2)
End if 

Fnd_Gen_AskCooperative("Fnd_Dlg_Alert"; New collection($message_t; $button_t))
