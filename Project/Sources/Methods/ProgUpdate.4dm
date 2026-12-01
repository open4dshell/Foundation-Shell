//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: ProgUpdate (number)

// Allows an older Foundation based database to use the new Fnd_Dlg routines.
// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $number_i : Longint : The current progress

// Returns: Nothing

// Created by Dave Batton on Jul 27, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($number_i : Integer)

Fnd_Cmpt_Init

Fnd_Dlg_MessageUpdate($number_i)

If (Fnd_Dlg_MessageCanceled)
	Fnd_Cmpt_SetBooleanValue("ThermoAbort"; True)
End if 
