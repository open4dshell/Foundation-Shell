//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_Init

// Initializes the Fnd_Pref routines.

// The preferences live in Storage.Fnd.Pref, guarded by an Initialized key:

//   Storage.Fnd.Pref.preferences  an object keyed by preference name, each
//                                 holding {type; value; scope; modified}
//   Storage.Fnd.Pref.userName     the name the server preferences are owned by

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 25, 2003
// Modified by Dave Batton on Feb 4, 2004
//   Updated to version 4.0.2.
// Modified by Dave Batton on May 30, 2004
//   Updated to version 4.0.3.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Pref_Info method.
// Modified by Dave Batton on Mar 23, 2006
//   Added a semaphore timeout variable.
//   Added support for storing preferences in the data file.
// Mod by Wayne Stewart, 2023-07-26
//   Moved the test for the semaphore to inside the initialisation routine
//   previously the semaphore was set and unset every time Fnd_XXX_Init is called
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $currentUser_t : Text
var $create_b : Boolean

Fnd_Init  // All Init methods must call this method

If (Fnd.Pref=Null)  // So we only do this once per process. Built first: Fnd_Pref_LoadPrefs, below, parses XML and its error handler reads it.
	Fnd.Pref:=New object("XMLElement_t"; "")  // The element being parsed, for Fnd_Pref_ErrorHandler.
End if 

If ((Storage.Fnd.Pref=Null) || (Not(Bool(Storage.Fnd.Pref.Initialized))))  // So we only do this once per session.
	
	// Before the semaphore is taken: its first call in a session may open the installer, and
	//   Fnd_Pref_Localize, below, would otherwise make that call under the semaphore.
	Fnd_Gen_Init
	
	$create_b:=Fnd_Gen_ConfirmCreateTable("Fnd_Pref")  // Asked before the semaphore is taken: a dialog must not be held under it
	
	If (Not(Semaphore(Fnd_Pref_Semaphore; Fnd_Pref_SemaphoreTimeout)))
		
		// Modified by: Wayne Stewart (27/02/09)
		If ($create_b)
			Fnd_Pref_CreateTable  //  Build the table
		End if 
		
		// The six structure pointers that used to be set up here are gone with
		//   the classic record commands that needed them. The module reaches
		//   [Fnd_Pref] through ds.Fnd_Pref now, which resolves against the host's
		//   datastore at runtime and needs nothing declared.
		
		Fnd_Pref_Localize
		
		// Read outside the lock, so only the assembly below holds it.
		$currentUser_t:=Current user
		
		Use (Storage.Fnd)
			
			// Re-tested inside the lock, because the test above is not one.
			If ((Storage.Fnd.Pref=Null) || (Not(Bool(Storage.Fnd.Pref.Initialized))))
				
				Storage.Fnd.Pref:=New shared object
				
				Use (Storage.Fnd.Pref)
					
					// One object keyed by preference name in place of the five
					//   parallel arrays. They were indexed in lockstep by hand,
					//   so a name, its type, its value, its scope and its
					//   modified flag could fall out of step and silently
					//   belong to different preferences.
					Storage.Fnd.Pref.preferences:=New shared object
					
					// See Fnd_Pref_UserName, which sets this and reloads.
					Storage.Fnd.Pref.userName:=$currentUser_t
					
					// Written last, so a reader testing it sees a complete object.
					Storage.Fnd.Pref.Initialized:=True
					
				End use 
				
			End if 
			
		End use 
		
		// After Initialized, which Fnd_Pref_LoadPrefs tests before it will run.
		Fnd_Pref_LoadPrefs
		
		// Nothing guards the region above. Try...Catch...End try would, but it
		//   arrived in 20 R5 and this component still builds on 20.x LTS, which
		//   is the floor. So if the build or the load raises and the user aborts,
		//   this line is not reached, the semaphore stays set for the rest of
		//   the session, and it surfaces later as -9990 from Fnd_Pref_SavePrefs
		//   at quit, where nothing can clear it, because only the setting
		//   process may.
		CLEAR SEMAPHORE(Fnd_Pref_Semaphore)
		
	Else 
		Fnd_Gen_BugAlert(Current method name; "Timed-out waiting for the semaphore.")
		
	End if 
	
End if 

