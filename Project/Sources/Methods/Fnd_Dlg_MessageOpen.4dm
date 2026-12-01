//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_MessageOpen

// Opens the message window.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 25, 2003
// Modified by Dave Batton on Dec 26, 2004
//   Now sets <>Fnd_Dlg_ProgAborted_b to False before launching the new process.
// Modified by Dave Batton on Jan 15, 2005
//   Removed the window title related variables.  Now passes the window title as a
//      parameter.  Gets the window title from the Fnd_Wnd component.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $processID_i : Integer
var $windowTitle_t : Text

Fnd_Dlg_Init

// Since we'll open the window in a new process, we need a way to get the settings to the new process.
// We could pass them as parameters, but this works just as well.
Use (Storage.Fnd.Dlg)
	Storage.Fnd.Dlg.MessageText_t:=Fnd.Dlg.Text1_t
	Storage.Fnd.Dlg.CancelButton_t:=Fnd.Dlg.Button1_t
	Storage.Fnd.Dlg.CanBeCancelled_b:=Fnd.Dlg.CanBeCancelled_b
	Storage.Fnd.Dlg.ProgAborted_b:=False  // DB041226 - Had to add this in case the current process checked it before the dialog opened.
End use 

$windowTitle_t:=Fnd_Wnd_Info("title")
Fnd_Wnd_Title("")  // Clear the title so it's not used elsewhere.

$processID_i:=New process("Fnd_Dlg_MessageOpen2"; Fnd_Gen_DefaultStackSize; Storage.Fnd.Dlg.MessageProcessName_t; $windowTitle_t; *)

Fnd_Dlg_MessageUpdate(Storage.Fnd.Dlg.ProgFrom_i)

// If the process was already running, call it so it updates its contents.
POST OUTSIDE CALL($processID_i)
IDLE  // Give the dialog an opportunity to update.
