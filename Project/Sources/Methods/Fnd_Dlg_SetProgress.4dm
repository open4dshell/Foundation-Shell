//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_SetProgress (to or from{; to})

// The developer calls this to set the From and To numbers.
// If only one number is passed, the From is assumed to be 1.

// Access: Shared

// Parameters: 
//   $inFrom_i : Longint : The ending number if no second parameter or the starting number
//   $inEndingNumber_i : Longint : The ending number (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 26, 2003
// Modified by Gary Boudreaux on Dec 21, 2008
//   Removed extraneous "[" in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inFrom_i : Integer; $inEndingNumber_i : Integer)

Fnd_Dlg_Init

Use (Storage.Fnd.Dlg)
	If (Count parameters=1)
		Storage.Fnd.Dlg.ProgFrom_i:=1
		Storage.Fnd.Dlg.ProgTo_i:=$inFrom_i
	Else 
		Storage.Fnd.Dlg.ProgFrom_i:=$inFrom_i
		Storage.Fnd.Dlg.ProgTo_i:=$inEndingNumber_i
	End if 
End use 