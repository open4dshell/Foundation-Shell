//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_Path --> Text

// Gets or sets the folder of the current process's log.
// Pass a folder path to set it, or call with no parameter to read it.
// Setting it to an empty string returns the process to the default logs folder.

// Access: Shared

// Parameters:
//   $inFolder_t : Text : The log folder path to use (optional)

// Returns:
//   $logPath_t : Text : The folder path now in use by this process

// Created by Dave Batton on May 25, 2004
//Modified by: Walt Nelson (2/16/10) - added parameter *
// Mod by Wayne Stewart, (2018-10-30) - New system
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFolder_t : Text)->$logPath_t : Text

Fnd_Log_Init

If (Count parameters=1)
	Fnd.Log.logLabel:=""
	Fnd.Log.settings:=Null
	Fnd.Log.dedicated:=False
	Fnd.Log.folder:=$inFolder_t
End if 

If (Length(Fnd.Log.folder)=0)
	Fnd.Log.folder:=Storage.Fnd.Log.logsFolder  // Reset to default
End if 

$logPath_t:=Fnd.Log.folder

