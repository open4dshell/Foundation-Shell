//%attributes = {"invisible":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_RunCooperative (method {; parameter})

// Runs one of Foundation's methods that is not thread-safe, and returns when it has
//   finished. Any process can call this, preemptive or not.

// The method can take one text parameter and cannot return a value: it must leave its
//   result in Storage. Never mark the method as capable, and never call this inside a
//   Use block or while holding a semaphore that the method needs.

// ```
//   Fnd_Gen_RunCooperative("Fnd_Loc_LoadStringList"; "Fnd_Dlg")
// ```

// Access: Private

// Parameters:
//   $method_t : Text : The method to run
//   $parameter_t : Text : The parameter to pass to it (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

#DECLARE($method_t : Text; $parameter_t : Text)

var $processName_t : Text
var $processNumber_i; $giveUpTime_i : Integer

Case of 
	: (Fnd_Shell_IsPreemptive)
		// The parameter is in the name, so callers wanting the same thing share one process
		//   and callers wanting different things do not.
		$processName_t:="$"+$method_t+$parameter_t
		Fnd_Shell_ExcludeFromQuit($processName_t)
		
		If ($parameter_t="")
			$processNumber_i:=New process($method_t; 0; $processName_t; *)  // * = one only, when several processes arrive together
		Else 
			$processNumber_i:=New process($method_t; 0; $processName_t; $parameter_t; *)
		End if 
		
		$giveUpTime_i:=Tickcount+(30*60)  // 30 seconds
		
		While ((Process number($processName_t)#0) & (Tickcount<$giveUpTime_i))
			DELAY PROCESS(Current process; 1)
		End while 
		
		If (Process number($processName_t)#0)
			LOG EVENT(Into system standard outputs; $processName_t+" did not finish within 30 seconds.")  // Not the log: it may be waiting for this
		End if 
		
		// By name in both cases below, so the compiler does not follow the call.
	: ($parameter_t="")
		EXECUTE METHOD($method_t)
		
	Else 
		EXECUTE METHOD($method_t; *; $parameter_t)
		
End case 
