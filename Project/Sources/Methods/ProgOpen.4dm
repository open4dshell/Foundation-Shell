//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: ProgOpen (total; message; {window title{; button text}})

// Allows an older Foundation based database to use the new Fnd_Dlg routines.
// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $total_i : Longint : The total to count up to
//   $message_t : Text : The message to display
//   $inWindowTitle_t : Text : The window title (optional)
//   $inButtonText_t : Text : The button label (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 27, 2003
// Modified by Dave Batton on Feb 18, 2006
//   Removed an extra unused parameter from the call to Fnd_Cmpt_GetBooleanValue.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($total_i : Integer; $message_t : Text; $inWindowTitle_t : Text; $inButtonText_t : Text)

Fnd_Cmpt_Init

Fnd_Dlg_SetProgress($total_i)
Fnd_Dlg_SetText($message_t)

If (Count parameters>=3)
	Fnd_Wnd_Title($inWindowTitle_t)
	If (Count parameters>=4)
		Fnd_Dlg_SetButtons($inButtonText_t)
	End if 
End if 

Fnd_Dlg_SetCancelable(Fnd_Cmpt_GetLongintValue("ThermoCan")=1)

If (Fnd_Cmpt_GetBooleanValue("gCenterWind"))  // DB-60218
	Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)
End if 

Fnd_Cmpt_SetBooleanValue("ThermoAbort"; False)

Fnd_Dlg_MessageOpen
