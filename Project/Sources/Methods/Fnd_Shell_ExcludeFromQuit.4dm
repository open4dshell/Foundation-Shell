//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_ExcludeFromQuit (process name)

// Tells Foundation not to worry about the specified process when trying to quit.

// Access: Shared

// Parameters: 
//   $processName_t : Text : The name of the process

// Returns: Nothing

// Created by Dave Batton on Sep 17, 2003
// Modified by Dave Batton on Jun 13, 2004
//   Removed the call to Fnd_Shell_Init.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($processName_t : Text)

// We don't call Fnd_Shell_Init here, because this might be called from a local process
//   when the shell component isn't initialized, and that causes all kinds of problems.
//   Fnd_Shell_InitStorage only makes the shared object the names live in.
Fnd_Shell_InitStorage

If (Storage.Fnd.Shell.noQuitProcessNames.indexOf($processName_t)=-1)
	Use (Storage.Fnd.Shell.noQuitProcessNames)
		Storage.Fnd.Shell.noQuitProcessNames.push($processName_t)
	End use 
End if 
