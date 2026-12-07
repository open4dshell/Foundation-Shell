//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_SavePrefs

// Save's the user's local and server preferences.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 6, 2006
// Renamed the original Fnd_Pref_SavePrefs routine to Fnd_Pref_SaveLocalPrefs.
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

var $processName_t : Text
var $processNumber_i : Integer

Fnd_Pref_Init

Error:=0

// We need to be careful not to access the data file if this is a local process.
$processName_t:=Current process name

If ($processName_t#"$@")
	If (Not(Semaphore(Fnd_Pref_Semaphore; Fnd_Pref_SemaphoreTimeout)))
		Fnd_Pref_SaveLocalPrefs
		Fnd_Pref_SaveServerPrefs
		
		CLEAR SEMAPHORE(Fnd_Pref_Semaphore)
		
	Else 
		Error:=-9990  // This is a general 4D time-out error number.
	End if 
	
	If (Error#0)
		ALERT("There was a problem saving the preferences file. ["+String(Error)+"]")  // ### Needs improvement.
	End if 
	
Else 
	$processNumber_i:=New process("Fnd_Pref_SavePrefs"; Fnd_Gen_DefaultStackSize; "Fnd_Pref process"; *)
End if 