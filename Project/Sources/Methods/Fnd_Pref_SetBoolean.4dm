//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_SetBoolean (name; value{; scope})

// Saves a Boolean value in the user's preferences file.
// The scope is a constant - Fnd_Pref_Local, Fnd_Pref_Server, Fnd_Pref_Shared -
//   or a label: any text, which becomes the owner of a row in [Fnd_Pref] and
//   so gives the caller a namespace of its own, written through at once.

// Access: Shared

// Parameters: 
//   $itemName_t : Text : The name of the preference item
//   $itemValue_b : Boolean : The Boolean value to save
//   $inItemScope_v : Variant : How to save it - a scope constant or a label (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 16, 2003
// Modified by Dave Batton on Mar 23, 2006
//   Changed the semaphore timeout to a variable.
//   Now displays a BugAlert if the semaphore times-out.
//   Added the scope parameter.
// Modified by Wayne Stewart on 2023-07-27:
//   Replaced the Interprocess "constants" with actual constants
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($itemName_t : Text; $itemValue_b : Boolean; $inItemScope_v : Variant)

var $itemValue_t : Text
var $itemScope_v : Variant

If (Count parameters>=3)
	$itemScope_v:=$inItemScope_v
Else 
	$itemScope_v:=Fnd_Pref_Local
End if 

Fnd_Pref_Init

If (Not(Semaphore(Fnd_Pref_Semaphore; Fnd_Pref_SemaphoreTimeout)))  // DB060323 - Changed the timeout to a variable.
	If ($itemValue_b)
		$itemValue_t:="true"
	Else 
		$itemValue_t:="false"
	End if 
	Fnd_Pref_SetValue($itemName_t; Is boolean; $itemValue_t; $itemScope_v)
	
	CLEAR SEMAPHORE(Fnd_Pref_Semaphore)
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Timed-out waiting for the semaphore.")
End if 
