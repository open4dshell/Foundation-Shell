//%attributes = {"invisible":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_Init

// Builds Storage.Fnd.Nav (the palette's buttons, shared by every process) and
//   Fnd.Nav (the label texts the palette form binds to) used by the Fnd_Nav routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 5, 2003
// Modified by Dave Batton on Feb 4, 2004
//   Updated to version 4.0.2 (skipped 4.0.1).
// Modified by Dave Batton on May 22, 2004
//   Updated the version number to 4.0.3.
//   Added initialization of the new <>Fnd_Nav_NeedsRedraw_b,
//   <>Fnd_Nav_Semaphore_t, and <>Fnd_Nav_MaxButtons_i variables.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Nav_Info method.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $button_i : Integer

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Nav=Null) || (Not(Bool(Storage.Fnd.Nav.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.Nav=Null)
			Storage.Fnd.Nav:=New shared object("WindowReference"; -1; "ProcessName"; "$Fnd_Nav: Navigation Palette")
		End if
		Use (Storage.Fnd.Nav)
			// The collection is made here, not in the literal, and also when an older
			//   Init made the object without it (a reload in a running session).
			If (Storage.Fnd.Nav.buttons=Null)
				Storage.Fnd.Nav.buttons:=New shared collection  // One {label; tableNumber; methodName; foregroundColor; backgroundColor} per button, in palette order. Writes go through Fnd_Nav_Add and Fnd_Nav_Delete.
			End if
			Storage.Fnd.Nav.maxButtons:=40  // The most buttons the palette form can handle.
			Storage.Fnd.Nav.needsRedraw:=False  // Set to True when the palette must update itself.
			Storage.Fnd.Nav.Initialized:=True
		End use
	End use
End if

If (Fnd.Nav=Null)  // So we only do this once per process.
	Fnd.Nav:=New object
	For ($button_i; 1; Num(Storage.Fnd.Nav.maxButtons))
		Fnd.Nav["label"+String($button_i)]:=""  // The palette form's inputs are bound to Form.label1 … Form.label40; Fnd_Nav_WindowWidth fills them.
	End for
End if
