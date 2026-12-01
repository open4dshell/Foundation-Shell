//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_CloseBox ({add close box?}) --> Boolean

// Adds a close box to the upcoming window. Also returns the current setting.
// This method replaces the original Fnd_Wnd_SetCloseBox method, which is now obsolete.

// Access: Shared

// Parameters: 
//   $closeBox_b : Boolean : Add a close box? (optional)

// Returns: 
//   $0 : Boolean : Current setting

// Created by Dave Batton on Apr 23, 2005
// WBS 4 November 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($closeBox_b : Boolean) : Boolean

Fnd_Wnd_Init

If (Count parameters>=1)
	Fnd.Wnd.CloseBox_b:=$closeBox_b
End if 

return Fnd.Wnd.CloseBox_b