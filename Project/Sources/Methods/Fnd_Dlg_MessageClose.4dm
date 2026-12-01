//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_MessageClose

// Closes the progress indicator window.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 25, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Changed the call to Fnd_Dlg_Reset to just setting the Fnd_Dlg_Initialized_b variable to False.
// Modified by Gary Boudreaux on Dec 21, 2008
//   Corrected method name in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Dlg_Init

Repeat 
	Use (Storage.Fnd.Dlg)
		Storage.Fnd.Dlg.MessageClose_b:=True
	End use 
	POST OUTSIDE CALL(Process number(Storage.Fnd.Dlg.MessageProcessName_t))
Until (Process number(Storage.Fnd.Dlg.MessageProcessName_t)<=0)

Fnd.Dlg:=Null  // DB040205 - So the settings get reset to the default values.
