//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_WindowItem

// This method is called whenever any of the items in the Window menu
//   is selected.  This method brings the associated window to the front, or closes
//   all of the windows.  The item parameter is the window reference, or "closeAll".

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Oct 21, 2003
// Modified by Dave Batton on Jan 16, 2004
//   Now tests to make sure we don't try to access an array element larger than the array size.
// Modified by Dave Batton on Jan 29, 2004
//   Fixed the bug I introduced in the Jan 16 fix.  None of the Window items worked.
// Modified by Dave Batton on Mar 16, 2006
//   I was calling some other menu routines that used semaphores from within the
//   semaphore that's used here. Bad thing! Moved these so they happen outside
//   of the semaphore.
//   Changed the timeout value to use the new variable rather than being hard-coded.
// WBS 4 FEB 2025: Replace PROCESS PROPERTIES call
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $parameter_t : Text
var $window_i : Integer

Fnd_Menu_Init

$parameter_t:=Get selected menu item parameter

If ($parameter_t="closeAll")
	Fnd_Wnd_CloseAllWindows
	
Else 
	$window_i:=Num($parameter_t)
	
	If (Window process($window_i)>0)
		Fnd_Wnd_BringToFront($window_i)
		
	Else 
		// The window has gone, so the menu is out of date.  Rebuild it from the registry.
		Fnd_Menu_MenuBar("*")
	End if 
End if 
