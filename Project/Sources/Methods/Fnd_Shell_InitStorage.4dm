//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_InitStorage

// Makes Storage.Fnd.Shell, the shared state of the Fnd_Shell routines, if it
//   does not exist yet: running (set by Fnd_Shell_OnStartup, cleared by
//   Fnd_Shell_Quitter) and noQuitProcessNames (Fnd_Shell_ExcludeFromQuit).
//   Separate from Fnd_Shell_Init because Fnd_Shell_ExcludeFromQuit may run in
//   a process where the shell is not initialised, and must not initialise it.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-09)
//     FND-35: replaces <>Fnd_Shell_Running_b and <>Fnd_Shell_NoQuitProcessNames_at
// ----------------------------------------------------

Fnd_Init  // Makes Storage.Fnd

If (Storage.Fnd.Shell=Null)
	Use (Storage.Fnd)
		If (Storage.Fnd.Shell=Null)  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Shell:=New shared object
		End if 
	End use 
End if 

// The properties are added separately, so an object made by an older Fnd_Shell_Init
//   in the same session (a reload in development) is completed rather than trusted.
If ((Storage.Fnd.Shell.running=Null) || (Storage.Fnd.Shell.noQuitProcessNames=Null) || (Storage.Fnd.Shell.hostMethods=Null))
	Use (Storage.Fnd.Shell)
		If (Storage.Fnd.Shell.running=Null)
			Storage.Fnd.Shell.running:=False
		End if 
		If (Storage.Fnd.Shell.noQuitProcessNames=Null)
			Storage.Fnd.Shell.noQuitProcessNames:=New shared collection
		End if 
		If (Storage.Fnd.Shell.hostMethods=Null)
			Storage.Fnd.Shell.hostMethods:=New shared object  // See Fnd_Shell_FindMethod.
		End if 
	End use 
End if 
