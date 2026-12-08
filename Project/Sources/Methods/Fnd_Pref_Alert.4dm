//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_Alert (message)

// Displays an alert message.  Uses the Foundation Dialog module alert if available.

// Access: Private

// Parameters: 
//   $message_t : Text : The alert message text

// Returns: Nothing

// Created by Dave Batton on Aug 20, 2003
// Modified by Dave Batton on Jan 15, 2005
//   Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition.
// [1] Modified by: John Craig (1/7/10) changed Fnd_Wnd_SetPosition to Fnd_Wnd_Position
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------


//If (Fnd_Gen_ComponentAvailable("Fnd_Dlg"))
//EXECUTE METHOD("Fnd_Wnd_Position"; *; Fnd_Wnd_MacOSXSheet)  // [1]
//EXECUTE METHOD("Fnd_Dlg_Alert"; *; $message_t)
//Else 
//ALERT($message_t)
//End if 

#DECLARE($message_t : Text)

If (Fnd_Shell_IsPreemptive)
	Fnd_Gen_AskCooperative(Current method name; New collection($message_t))
	
Else 
	// By name, so the compiler does not follow the calls: neither method is thread-safe.
	EXECUTE METHOD("Fnd_Wnd_Position"; *; Fnd_Wnd_MacOSXSheet)
	EXECUTE METHOD("Fnd_Dlg_Alert"; *; $message_t)
End if 
