//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_Init

// Initializes the Fnd_Pref routines.

// The preferences live in Storage.Fnd.Pref:

//   Storage.Fnd.Pref.preferences  an object keyed by preference name, each
//                                 holding {type; value; scope; modified}
//   Storage.Fnd.Pref.userName     the name the server preferences are owned by
//   Storage.Fnd.Pref.loaded       True once the preferences have been read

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
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process, and waits for the preferences to be read
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If (Fnd.Pref=Null)  // So we only do this once per process. Built first: Fnd_Pref_LoadPrefs, below, parses XML and its error handler reads it.
	Fnd.Pref:=New object("XMLElement_t"; ""; "loading"; False)  // The element being parsed, for Fnd_Pref_ErrorHandler.
End if 

// So we only do this once per session. "loaded" rather than "Initialized", which is set
//   before the preferences are read: a process arriving in between would not find its
//   preference, and would then store its default over the real one.
// "loading" is for this process arriving here again from inside the load, as the alert
//   in Fnd_Pref_ErrorHandler does. It would wait for a semaphore it holds itself.
If ((Not(Bool(Storage.Fnd.Pref.loaded))) & (Not(Bool(Fnd.Pref.loading))))
	
	// Before the semaphore is taken: its first call in a session may open the installer.
	Fnd_Gen_Init
	
	If (Storage.Fnd.Pref=Null)
		Fnd_Gen_RunCooperative("Fnd_Pref_Load")  // The table and the strings. Takes the semaphore itself.
	End if 
	
	If (Not(Semaphore(Fnd_Pref_Semaphore; Fnd_Pref_SemaphoreTimeout)))
		
		If (Not(Bool(Storage.Fnd.Pref.loaded)))  // Another process may have loaded them while this one waited.
			
			Fnd.Pref.loading:=True
			
			// The module reaches [Fnd_Pref] through ds.Fnd_Pref, which resolves
			//   against the host's datastore at runtime and needs nothing declared.
			
			If (Storage.Fnd.Pref=Null)
				
				Use (Storage.Fnd)
					
					Storage.Fnd.Pref:=New shared object
					
					Use (Storage.Fnd.Pref)
						
						// One object keyed by preference name in place of the five
						//   parallel arrays. They were indexed in lockstep by hand,
						//   so a name, its type, its value, its scope and its
						//   modified flag could fall out of step and silently
						//   belong to different preferences.
						Storage.Fnd.Pref.preferences:=New shared object
						
						// See Fnd_Pref_UserName, which sets this and reloads.
						Storage.Fnd.Pref.userName:=Current user
						
						// Fnd_Pref_LoadPrefs tests this before it will run.
						Storage.Fnd.Pref.Initialized:=True
						
					End use 
					
				End use 
				
			End if 
			
			Fnd_Pref_LoadPrefs
			
			Use (Storage.Fnd.Pref)
				Storage.Fnd.Pref.loaded:=True
			End use 
			
			Fnd.Pref.loading:=False
			
		End if 
		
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
