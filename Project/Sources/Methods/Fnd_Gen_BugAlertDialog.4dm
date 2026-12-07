//%attributes = {"invisible":true,"preemptive":"incapable"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_BugAlertDialog (method; description; seconds)

// Shows the alert or notification for Fnd_Gen_BugAlert, which runs it on the UI worker.

// Access: Private

// Parameters:
//   $methodName_t : Text : The method reporting the problem
//   $description_t : Text : Details about the problem
//   $seconds_i : Integer : How long a notification shows; 0 shows an alert instead

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-07
//   The code is from Fnd_Gen_BugAlert, by Dave Batton
// ----------------------------------------------------

#DECLARE($methodName_t : Text; $description_t : Text; $seconds_i : Integer)

// Marked incapable on purpose: this may be the UI worker's first method, which decides
//   for good whether that worker can open windows.

// Excluded from the quit sweep so the process cannot be closed out from under its own dialog.
If (Current process#1)
	Fnd_Shell_ExcludeFromQuit(Current process name)
End if 

If ($seconds_i>0)
	
	// A notification rather than an alert, because nothing dismisses an
	//   ALERT except a person. See Fnd_Gen_BugAlert: this is the unattended case.
	DISPLAY NOTIFICATION($methodName_t; $description_t; $seconds_i)
	
Else 
	ALERT("A problem has occurred in the "+$methodName_t+" method.\r\r"+$description_t+"\r\rPlease notify the database developer.")
	Fnd_Gen_Trace
	
End if 
