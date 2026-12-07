//%attributes = {"invisible":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Init

// Initialises the Fnd objects that every module hangs its state on.

// Calls Compiler_Fnd for the declarations, then creates Storage.Fnd if it does
//   not exist. Every module's own Init method starts by calling this, so it runs
//   many times and must stay safe to repeat.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (2019-10-26)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-07 - Safe when preemptive processes arrive together; start Fnd_FontDiscovery once per session
// ----------------------------------------------------
var $pid_i : Integer

Compiler_Fnd

// Create the Storage object if it doesn't exist
If (Storage.Fnd.Initialized=Null)
	Use (Storage)
		If (Storage.Fnd.Initialized=Null)  // Re-tested inside the lock: preemptive processes do arrive together, and the second replaced the first's object
			Storage.Fnd:=New shared object("Initialized"; True)
		End if 
	End use 
End if 

// We also check for the fonts here as well, however it must run as a new process
// Asked for once: with no windows (headless) the fonts are never found, and every call started a process
If ((Storage.font=Null) & (Not(Bool(Storage.Fnd.fontsRequested))))
	Use (Storage.Fnd)
		Storage.Fnd.fontsRequested:=True
	End use 
	$pid_i:=New process("Fnd_FontDiscovery"; 0; "Fnd_FontDiscovery")
End if 

// Now the object for this process
If (Fnd.Initialized=Null)
	If (Fnd=Null)
		Fnd:=New object("Initialized"; True)
	End if 
End if 



