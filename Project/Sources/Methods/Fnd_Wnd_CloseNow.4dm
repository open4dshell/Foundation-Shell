//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_CloseNow --> Boolean

// Returns True if Foundation is trying to close all windows due to
//   the user Option-clicking a window's close box, or if the current form's
//   window has been asked to close by Fnd_Wnd_CloseWindow or Close All.

// Access: Shared

// Parameters: None

// Returns: 
//   $0 : Boolean : True if it's time to close the window

// Created by Dave Batton on Sep 11, 2003
// WBS 4 November 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$closeNow_b : Boolean

Fnd_Wnd_Init

$closeNow_b:=(Bool(Storage.Fnd.Wnd.closing) || ((Fnd.Wnd#Null) && (Current form window=Fnd.Wnd.closeRequested) && (Current form window#0)))
