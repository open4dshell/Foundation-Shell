//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_CancelCloseAll

// Call this to end Foundation's attempts to close all windows.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 17, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Wnd_Init

Use (Storage.Fnd.Wnd)
	Storage.Fnd.Wnd.closing:=False
End use 

If (Fnd.Wnd#Null)  // A single-window request that was vetoed must not linger.
	Fnd.Wnd.closeRequested:=0
End if 
