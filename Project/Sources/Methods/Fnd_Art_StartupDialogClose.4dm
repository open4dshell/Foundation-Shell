//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_StartupDialogClose

// Closes the startup message.  Safe to call even if no startup message was displayed.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 2, 2003
// ----------------------------------------------------


CALL FORM(Storage.Fnd.Art.WindowReference; "Fnd_Wnd_Cancel")

Use (Storage.Fnd.Art)  //  Store the Window reference
	Storage.Fnd.Art.WindowReference:=-1
End use 

