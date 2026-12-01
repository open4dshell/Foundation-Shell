//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_SavePosition ({name{; window ref}})

// Saves the frontmost window of the current process in the user's prefernces
//   file (if the Foundation Preferences component is available).
// This is basically the same as calling Fnd_Pref_SetWindow, but you don't have
//   to check first to see if the Preferences component is available.

// Access: Shared

// Parameters: 
//   $preferenceName_t : Text : The name of the preference item (optional)
//   $windowReference_i : Longint : The window to save (optional)

// Returns: Nothing

// Created by Dave Batton on May 20, 2004
// Mod by Wayne Stewart, 2023-07-26: remove check to see if Prefs component is available 
// ----------------------------------------------------

#DECLARE($preferenceName_t : Text; $windowReference_i : Integer)

Case of 
	: (Count parameters=0)
		Fnd_Pref_SetWindow
		
	: (Count parameters=1)
		Fnd_Pref_SetWindow($preferenceName_t)
		
	: (Count parameters=2)
		Fnd_Pref_SetWindow($preferenceName_t; $windowReference_i)
		
	Else 
		Fnd_Gen_BugAlert(Current method name; "An incorrect number of parameters was passed.")
End case 
