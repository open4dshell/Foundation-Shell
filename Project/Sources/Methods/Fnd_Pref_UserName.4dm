//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_UserName ({name}) --> Text

// Gets and sets the current user name for the preferences system.

// Access: Shared

// Parameters: 
//   $inName_t : Text : The new user name (optional)

// Returns: 
//   $userName_t : Text : The current user name

// Created by Dave Batton on Feb 6, 2006
// Modified by Gary Boudreaux on Dec 22, 2008
//   Enhanced parameter description to reflect optional aspect in header info
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Other processes wait while the preferences are reloaded
// ----------------------------------------------------

#DECLARE($inName_t : Text)->$userName_t : Text

// The name used to be assigned before Fnd_Pref_Init and that method had a test
//   to leave it alone if it was already set. There is nowhere to put it before
//   Storage.Fnd.Pref exists, so the order is the plain one now: initialize,
//   then set the name, then reload under it. The effect is the same and
//   Fnd_Pref_Init no longer needs to know this method exists.
Fnd_Pref_Init

If (Count parameters>=1)
	
	Use (Storage.Fnd.Pref)
		Storage.Fnd.Pref.userName:=$inName_t
	End use 
	
	// Fnd_Pref_Init holds the semaphore over its own call to
	//   Fnd_Pref_LoadPrefs; this is the other way in, so it does the same.
	If (Not(Semaphore(Fnd_Pref_Semaphore; Fnd_Pref_SemaphoreTimeout)))
		
		// Other processes wait in Fnd_Pref_Init until this is done. Not before the semaphore
		//   is held: Fnd_Pref_Remove calls this method while holding it.
		Fnd.Pref.loading:=True
		Use (Storage.Fnd.Pref)
			Storage.Fnd.Pref.loaded:=False
		End use 
		
		Fnd_Pref_LoadPrefs  // We need to redo this.
		
		Use (Storage.Fnd.Pref)
			Storage.Fnd.Pref.loaded:=True
		End use 
		Fnd.Pref.loading:=False
		
		CLEAR SEMAPHORE(Fnd_Pref_Semaphore)
		
	Else 
		Fnd_Gen_BugAlert(Current method name; "Timed-out waiting for the semaphore.")
	End if 
	
End if 

$userName_t:=String(Storage.Fnd.Pref.userName)