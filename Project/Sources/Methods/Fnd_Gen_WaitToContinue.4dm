//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_WaitToContinue (boolean)

// Causes a process to wait

// Access: Shared

// Parameters: C_BOOLEAN($1)

// Returns: 
//   $waitToContinue_b : Boolean : whether or not to wait

// Added by Walt Nelson on 2/19/10
// Created by Wayne Stewart Jun 18, 2009
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inBoolean_b : Boolean)->$waitToContinue_b : Boolean

Fnd_Gen_Init

If (Count parameters=1)
	Use (Storage.Fnd.Gen)
		Storage.Fnd.Gen.waitToContinue:=$inBoolean_b
	End use 
End if 

IDLE

$waitToContinue_b:=Bool(Storage.Fnd.Gen.waitToContinue)
