//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_SetWindow ({name{; window ref}})
// Option 2:  Fnd_Pref_SetWindow (name; left; top; right; bottom)

// Saves the coordinates of the current window in the user's preferences file.
// If no name is specified, the current process name is used.
// If no window is specified, the frontmost window of the current process is used.
// A preemptive process has no windows, so it must pass the coordinates (option 2).

// Access: Shared

// Parameters: 
//   $prefName_t : Text : The name of the preference item (optional)
//   $left_i : Longint : The window to save (optional)

// Or: 
//   $prefName_t : Text : The name of the preference item
//   $left_i : Longint : The left coordinate
//   $top_i : Longint : The top coordinate
//   $right_i : Longint : The right coordinate
//   $bottom_i : Longint : The bottom coordinate

// Returns: Nothing

// Created by Dave Batton on Sep 16, 2003
// Modified by Dave Batton on Mar 17, 2004Is Window Coordinates
//   Now the preference name is optional.
// Modified by Dave Batton on Mar 23, 2006
//   Changed the semaphore timeout to a variable.
//   Now displays a BugAlert if the semaphore times-out.
// Modified by Wayne Stewart on 2023-07-27:
//   Replaced the Interprocess "constants" with actual constants
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Thread-safe, if it is passed the coordinates
// ----------------------------------------------------

#DECLARE($prefName_t : Text; $left_i : Integer; $top_i : Integer; $right_i : Integer; $bottom_i : Integer)

var $prefValue_t : Text
var $windowRef_i : Integer
var $currentProcess_i : Integer
var $noWindow_b : Boolean

$currentProcess_i:=Current process
$noWindow_b:=((Count parameters<5) & Fnd_Shell_IsPreemptive)

Case of 
	: ($noWindow_b)
		Fnd_Gen_BugAlert(Current method name; "A preemptive process has no windows, so it must pass the coordinates. Nothing was saved.")
		
	: (Count parameters=0)
		$prefName_t:=Current process name
		//%T-
		GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; Fnd_Pref_GetProcessWindowRef($currentProcess_i))
		//%T+
		
	: (Count parameters=1)
		//%T-
		GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; Fnd_Pref_GetProcessWindowRef($currentProcess_i))
		//%T+
		
	: (Count parameters=2)
		
		// $left_i is both the window reference on the way in and the first thing
		//   GET WINDOW RECT writes on the way out. Copied first so the command is
		//   not being handed a variable it is in the middle of replacing.
		$windowRef_i:=$left_i
		//%T-
		GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $windowRef_i)
		//%T+
		
	: (Count parameters=5)
		
	Else 
		Fnd_Gen_BugAlert(Current method name; "An incorrect number of parameters was passed.")
End case 

If (Not($noWindow_b))
	Fnd_Pref_Init

	If (Not(Semaphore(Fnd_Pref_Semaphore; Fnd_Pref_SemaphoreTimeout)))  // DB060323 - Changed the timeout to a variable.
		$prefValue_t:=String($left_i)+", "+String($top_i)+", "+String($right_i)+", "+String($bottom_i)
		Fnd_Pref_SetValue($prefName_t; Is Window Coordinates; $prefValue_t; Fnd_Pref_Local)
		CLEAR SEMAPHORE(Fnd_Pref_Semaphore)
	
	Else 
		Fnd_Gen_BugAlert(Current method name; "Timed-out waiting for the semaphore.")
	End if
End if 
