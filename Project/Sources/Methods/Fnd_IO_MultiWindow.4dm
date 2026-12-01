//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_MultiWindow ({multi-window?}) --> Boolean

// Allows the developer to get and set the multi-window setting.
// Multi-window means the input forms are displayed in windows separate from
//   the output lists. If multi-window is false, the input form is displayed in the
//   same window as the output form.
// The setting is for the current process.

// Access: Shared

// Parameters: 
//   $inMulti_b : Boolean : True to begin multi-window mode (optional)

// Returns: 
//   $multiWindowEnabled_b : Boolean : True if we're in multi-window mode

// Created by Dave Batton on Sep 9, 2004
// Modified by Dave Batton on Feb 23, 2005
//   Changed the IP var to a process var so this setting is now for the current
//   process, not for all processes.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inMulti_b : Boolean)->$multiWindowEnabled_b : Boolean

Fnd_IO_Init

If (Count parameters>=1)
	Fnd.IO.MultiWindow_b:=$inMulti_b
End if 

$multiWindowEnabled_b:=Fnd.IO.MultiWindow_b