//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_SetCancelable (cancelable?)

// Specify whether or not the upcoming dialog can be canceled.

// Access: Shared

// Parameters: 
//   $cancelable_b : Boolean : True if the message button should be enabled.

// Returns: Nothing

// Created by Dave Batton on Jul 26, 2003
// Modified by Gary Boudreaux on Dec 21, 2008
//   Removed extraneous return description in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($cancelable_b : Boolean)

Fnd_Dlg_Init

Fnd.Dlg.CanBeCancelled_b:=$cancelable_b

If ((Fnd.Dlg.CanBeCancelled_b) && (Fnd.Dlg.Button1_t=""))
	Fnd.Dlg.Button1_t:="*"  // Set the Cancel button to the default text.
End if 
