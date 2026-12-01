//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_LockInternalState (lock?)

// Locks the internal state for the dictionary module.

// Access: Private

// Parameters:
//   $lock_b : Boolean : True to Lock, False to Unlock

// Returns: Nothing

// Created by Rob Laveaux
// Modified by Dave Batton on Sep 21, 2007
//   Replaced the Assert_IsTrue command with a Fnd_Gen_BugAlert call.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($lock_b : Boolean)

var $semaphore_t : Text

Fnd_Dict_Init

$semaphore_t:="$Fnd_Dict_InternalState"

If ($lock_b)
	If (<>Fnd_Dict_LockCount_ai=0)
		While (Semaphore($semaphore_t; 10))
			IDLE
		End while 
	End if 
	
	<>Fnd_Dict_LockCount_ai:=<>Fnd_Dict_LockCount_ai+1
Else 
	
	<>Fnd_Dict_LockCount_ai:=<>Fnd_Dict_LockCount_ai-1
	If (<>Fnd_Dict_LockCount_ai=0)
		CLEAR SEMAPHORE($semaphore_t)
	End if 
	
End if 

If (<>Fnd_Dict_LockCount_ai<0)
	Fnd_Gen_BugAlert(Current method name; "Calls to this method are out of balance")
End if 
