//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Wnd_Title ({title}) --> Text

// Gets and sets the window title for the upcoming window.
// This method replaces the original Fnd_Wnd_Title method, which is now obsolete.

// Access: Shared

// Parameters: 
//   $windowTitle_t : Text : Window title (optional)

// Returns: 
//   $0 : Text : Next window title

// Created by Dave Batton on Apr 23, 2005
// WBS 7 NOV 2024: Swapping to #DECLARE and var
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($windowTitle_t : Text) : Text

Fnd_Wnd_Init

If (Count parameters>=1)
	Fnd.Wnd.WindowTitle_t:=$windowTitle_t
End if 

return Fnd.Wnd.WindowTitle_t