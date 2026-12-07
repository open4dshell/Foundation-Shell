//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_QuitNow ({quit?}) --> Boolean

// Returns True if the user wants to quit. Pass True to tell Foundation
//   to do its quit stuff now.

// Access: Shared

// Parameters: 
//   $inQuit_b : Boolean : Cause Foundation to quit now? (optional)

// Returns: 
//   $quitNow_b : Boolean : True if it's time to quit

// Created by Dave Batton on Sep 8, 2003
// Modified by Dave Batton on Feb 5, 2004
//   We no longer call Fnd_Gen_Init when we're just checking to see if it's time to quit.
// Modified by Dave Batton on Feb 26, 2006
//   Changed the "Fnd_Shell_Quitter" process from a local to a server process to
//     support the new features in the Preferences component.
// Modified by : Vincent TOURNIER (12/09/11)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inQuit_b : Boolean)->$quitNow_b : Boolean

var $processNumber_i : Integer

If (Count parameters>=1)
	Fnd_Gen_Init
	Use (Storage.Fnd.Gen)
		Storage.Fnd.Gen.quitting:=$inQuit_b
	End use 
	If ($inQuit_b)  // Modified by : Vincent TOURNIER (12/09/11)
		//If (Fnd_Gen_ComponentAvailable("Fnd_Shell"))
		$processNumber_i:=New process("Fnd_Shell_Quitter"; Fnd_Gen_DefaultStackSize; "Fnd_Shell_Quitter")  // DB060226
		//End if 
	End if 
End if 

// Read without Fnd_Gen_Init, to keep this fast: before Storage.Fnd.Gen exists nothing can be quitting.
$quitNow_b:=False
If (Storage.Fnd#Null)
	If (Storage.Fnd.Gen#Null)
		$quitNow_b:=Bool(Storage.Fnd.Gen.quitting)
	End if 
End if 
