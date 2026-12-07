//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_FileName (path) --> Text

// Gets or sets the file name of the current process's log.
// Pass a file name to set it, or call with no parameter to read it.
// Setting it to an empty string returns the process to the default log file.
// Missing extensions use the run-wide preference; explicit extensions override it.

// Access: Shared

// Parameters:
//   $inPath_t : Text : The log file name to use (optional)

// Returns:
//   $logFileName_t : Text : The file name now in use by this process

// Created by Dave Batton on Dec 27, 2003
// Mod by Wayne Stewart (2018-10-30)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPath_t : Text)->$logFileName_t : Text

Fnd_Log_Init

If (Count parameters=1)
	Fnd.Log.logLabel:=""
	Fnd.Log.settings:=Null
	Fnd.Log.dedicated:=False
	Fnd.Log.file:=Fnd_Log_ResolveFileName($inPath_t)
End if 

If (Length(Fnd.Log.file)=0)  // If it's not defined 
	Fnd.Log.file:=Storage.Fnd.Log.defaultLog  // Reset to default
End if 

$logFileName_t:=Fnd.Log.file
