//%attributes = {"invisible":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_Init

// Builds the shared window registry (Storage.Fnd.Wnd) and the per-process settings (Fnd.Wnd) used by the Fnd_Wnd routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 14, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Updated to version 4.0.2 (skipped 4.0.1).
//   Moved the variable default settings from the old Fnd_Wnd_ResetProcess 
//   method into this method.
//   Updated the version number to 4.0.3.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Wnd_Info method.
// Modified by Dave Batton on Feb 19, 2005
//   Added a variable to hold a new semaphore name.
// Modified by Dave Batton on Apr 23, 2005
//   Sets the default window title, type, and position to values that can be tested  ` for in other components.
// Modified on March 2, 2006 by Jack Delay
//  Setup handling for multi-screen Mac systems (see also Fnd_Wnd_MoveOnScreen)
// Modified by Dave Batton on Mar 2, 2006
//   Now we set the window coordinates to 0. See Fnd_Wnd_Position.
//   Added a semaphore timeout variable.
//   Wrapped the IP initialization code in the semaphore.
// Mod by Wayne Stewart, 2023-07-26
//   Moved the test for the semaphore to inside the initialisation routine
//   previously the semaphore was set and unset every time Fnd_XXX_Init is called
// WBS 30 NOV 2024: Swap to Var and Declare
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Wnd=Null) || (Not(Bool(Storage.Fnd.Wnd.Initialized))))  // So we only do this once.
	
	Use (Storage.Fnd)
		
		// Re-tested inside the lock, in case two processes arrive together.
		If ((Storage.Fnd.Wnd=Null) || (Not(Bool(Storage.Fnd.Wnd.Initialized))))
			
			Storage.Fnd.Wnd:=New shared object("closing"; False)  // True while we're trying to close all of the windows.
			
			// The registry is added in a second Use: a shared collection created inside a shared object literal fails on 20.x.
			Use (Storage.Fnd.Wnd)
				Storage.Fnd.Wnd.windows:=New shared collection
				Storage.Fnd.Wnd.Initialized:=True  // Last, so nobody sees a half-built registry.
			End use 
			
		End if 
	End use 
	
End if 

If (Fnd.Wnd=Null)  // closeRequested may already be there, so this object is never replaced once made.
	Fnd.Wnd:=New object
End if 

If (Not(Bool(Fnd.Wnd.Initialized_b)))  // So we only do this once per process.
	// Set the default values that the developer will be able to override.
	Fnd.Wnd.WindowTitle_t:="*"  // DB050423 - A value we can test for in other components.
	Fnd.Wnd.WindowPosition_i:=-1  // DB050423 - A value we can test for in other components.
	Fnd.Wnd.CloseBox_b:=False  // True if the window has a close box.
	Fnd.Wnd.PositionPrefName_t:=""  // The name used to save the window position.
	Fnd.Wnd.Left_i:=0  // DB060301 - Added these coordinates.
	Fnd.Wnd.Top_i:=0
	Fnd.Wnd.Right_i:=0
	Fnd.Wnd.Bottom_i:=0
	Fnd.Wnd.RelativeTo_i:=0
	Fnd.Wnd.WindowType_i:=-1  // DB050423 - A value we can test for in other components.
	
	Fnd.Wnd.Initialized_b:=True
End if 
