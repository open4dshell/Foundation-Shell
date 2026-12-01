//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityOnErr

// The error handler Fnd_FCS_SanityRun installs: records the error in Storage.sched.sanityErrors
//   for the result, and shows nothing. Install it with ON ERR CALL; never call it directly.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

var $error_i : Integer

$error_i:=Error  // Kept, as recording the error may change it

If (Storage.sched#Null)
	If (Storage.sched.sanityErrors#Null)
		Use (Storage.sched)
			Storage.sched.sanityErrors.push("error "+String($error_i)+" in "+Error method+", line "+String(Error line)+": "+Error formula)
		End use
	End if
End if

Error:=$error_i
