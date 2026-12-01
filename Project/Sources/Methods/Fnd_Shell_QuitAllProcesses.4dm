//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_QuitAllProcesses --> Boolean

// Attempts to end all processes (except for 4D's) by bugging them until they end.
// Assumes they call the Fnd_Gen_QuitNow method to see if they're supposed to end.
// Doesn't try to end the current process.
// This method will give up (and return False) if any process cancels the Quit attempt
//   or if the timeout value is reached.

// Access: Private

// Parameters: None

// Returns: 
//   $completed_b : Boolean : True if all process ended as expected

// Created by Dave Batton on Sep 12, 2003
// Modified by Dave Batton on Mar 25, 2004
//   Localized the alert message.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$completed_b : Boolean

var $done_b; $timeoutReached_b : Boolean
var $timeout_i : Integer
var $currentProcessName_t; $problemProcess_t : Text
var $activity_o; $process_o : Object

If (Fnd_Gen_QuitNow)
	$completed_b:=True  // Assume success.
	
	$timeout_i:=Tickcount+(30*60)  // 30 second timout.
	
	$currentProcessName_t:=Current process name
	Repeat 
		$done_b:=True
		
		// Re-read each pass: processes disappear as they honour the request.
		//   Only existing processes are listed and 4D's own carry a negative
		//   type, which is what the state and origin guards used to establish.
		$activity_o:=Fnd_Shell_CommandWrapper("Process activity")
		
		For each ($process_o; $activity_o.processes)
			
			If ($process_o.type>0)  // If it's a process created by the developer's code, not by 4D...
				
				If ($process_o.name#$currentProcessName_t)  // If it's not the current process...
					
					If (Storage.Fnd.Shell.noQuitProcessNames.indexOf($process_o.name)=-1)  // If we haven't excluded it by calling Fnd_Shell_ExcludeFromQuit.
						RESUME PROCESS($process_o.number)  // In case it's sleeping.
						POST OUTSIDE CALL($process_o.number)  // Ask it to call Fnd_Gen_QuitNow.
						$done_b:=False  // Don't leave this loop yet.
						$problemProcess_t:=$process_o.name  // In case something won't quit, we can tell on it.
					End if 
					
				End if 
				
			End if 
			
		End for each 
		$timeoutReached_b:=(Tickcount>=$timeout_i)  // So we can check this twice with equal results.
	Until (($done_b) | (Not(Fnd_Gen_QuitNow)) | ($timeoutReached_b))
	
	If ($timeoutReached_b)
		ALERT(Fnd_Loc_GetString("Fnd_Gen"; "QuitTimeoutMessage"))  // DB040325 - Localized.
		$completed_b:=False
		Fnd_Gen_CancelQuit
	End if 
	
Else 
	$completed_b:=False  // Since Fnd_Gen_QuitNow returned False.
End if 
