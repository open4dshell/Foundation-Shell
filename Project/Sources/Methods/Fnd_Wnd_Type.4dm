//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_Type ({window type}) --> Number

// Sets and gets the window type for the next window to be opened.
// This method replaces the original Fnd_Wnd_SetType method, which is now obsolete.

// Access: Shared

// Parameters:
//   $windowType_i : Longint : Window type (optional)

// Returns:
//   $0 : Longint : Window type

// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter description in header
// Created by Dave Batton on Apr 23, 2005
// WBS 7 NOV 2024: Swapping to #DECLARE and var
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($windowType_i : Integer) : Integer

Fnd_Wnd_Init

If (Count parameters>=1)
	Fnd.Wnd.WindowType_i:=$windowType_i
End if 

return Fnd.Wnd.WindowType_i