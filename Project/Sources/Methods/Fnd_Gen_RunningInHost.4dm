//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_RunningInHost ({running in host?}) --> Boolean

// Tells whether Foundation is running as a component inside a host database.
//   With a parameter, records the answer; without one, returns it.

// Access: Shared

// Parameters:
//   $setFnd_Gen_RunningInHost_b : Boolean : True when Foundation is a component in a host (optional)

// Returns:
//   $isRunningInHost_b : Boolean : True when running in a host

// Created by Wayne Stewart on 2009-03-02
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($setFnd_Gen_RunningInHost_b : Boolean)->$isRunningInHost_b : Boolean


Fnd_Gen_Init

If (Count parameters=1)
	Use (Storage.Fnd.Gen)
		Storage.Fnd.Gen.runningInHost:=$setFnd_Gen_RunningInHost_b
	End use 
End if 

$isRunningInHost_b:=Bool(Storage.Fnd.Gen.runningInHost)

