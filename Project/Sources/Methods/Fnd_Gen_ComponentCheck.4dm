//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_ComponentCheck (calling component; required component)

// Alerts the developer if the specified component isn't available.  Then ends execution.

// Access: Shared

// Parameters: 
//   $callingComponent_t : Text : The internal name of the calling component
//   $requiredComponent_t : Text : The internal name of the required component

// Returns: Nothing

// Created by Dave Batton on Jul 28, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// We don't need to call Fnd_Gen_Init here just because the call to Fnd_Gen_ComponentAvailable will do it.

#DECLARE($callingComponent_t : Text; $requiredComponent_t : Text)

If (Not(Fnd_Gen_ComponentAvailable($requiredComponent_t)))
	ALERT("The "+$callingComponent_t+" component requires the "+$requiredComponent_t+" component. "+" Please install this component.")
	ABORT
End if 
