//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_ShutdownLogEnable ({enable?}) --> Boolean

// Turns the shutdown log on or off and returns whether it is on. It is off until turned on.
//   When on, each attempt to quit writes "Fnd_Shell Shutdown (<date and time>).txt" to the
//   host's Logs folder, naming what a stalled quit waits for. Call it once at startup, for
//   example in Fnd_Hook_Shell_Startup.

// Access: Shared

// Parameters:
//   $enable_b : Boolean : Turn the shutdown log on? (optional)

// Returns:
//   $enabled_b : Boolean : True if the shutdown log is on

// Created by Wayne Stewart on 2026-12-12
// ----------------------------------------------------

#DECLARE($enable_b : Boolean)->$enabled_b : Boolean

Fnd_Shell_InitStorage

If (Count parameters>=1)
	Use (Storage.Fnd.Shell)
		Storage.Fnd.Shell.shutdownLogOn:=$enable_b  // Storage, not a process object: the quit runs in another process
	End use 
End if 

$enabled_b:=Bool(Storage.Fnd.Shell.shutdownLogOn)
