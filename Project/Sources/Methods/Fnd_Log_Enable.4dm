//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_Enable ({enable?}) --> Boolean

// Allows the developer to turn the logger on or off.  Also returns True
//   if logging is currently enabled.

// Access: Shared

// Parameters: 
//   $inEnable_b : Boolean : Turn on logging? (optional)

// Returns: 
//   $loggingEnabled_b : Boolean : True if logging is enabled

// Created by Dave Batton on Dec 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inEnable_b : Boolean)->$loggingEnabled_b : Boolean

Fnd_Log_Init

If (Count parameters>=1)
	Fnd.Log.Enabled:=$inEnable_b
End if 

$loggingEnabled_b:=Fnd.Log.Enabled