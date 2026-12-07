//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_Init

// Initializes the state used by the Date routines. Every Fnd_Date method that
//   needs it calls it, so it runs often and is safe to repeat.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Apr 28, 2004
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Date_Info method.
// Modified by Dave Batton on Jan 11, 2007
//   Now calls the compiler method for each new process.
// Mod by Wayne Stewart, (2021-04-13) - Swap to New Fnd object system
//   I'll leave IP vars for the moment, my suspicion is that we can get rid of them all
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

Fnd_Init  // All init methods need to call the Fnd_Init method

If ((Storage.Fnd.Date=Null) || (Not(Bool(Storage.Fnd.Date.Initialized))))
	
	// Read outside the lock, so only the assembly below holds it.
	Fnd_Gen_RunCooperative("Fnd_Loc_LoadTranslation"; "Fnd_Date")  // Not thread-safe
	
	Use (Storage.Fnd)
		
		// Re-tested inside the lock, because the test above is not one.
		If ((Storage.Fnd.Date=Null) || (Not(Bool(Storage.Fnd.Date.Initialized))))
			
			Storage.Fnd.Date:=New shared object
			
			Use (Storage.Fnd.Date)
				Storage.Fnd.Date.months:=New shared object  // 4D's own month names for each language asked for; see Fnd_Date_LoadMonths.
				
				// Written last, so a reader testing it sees a complete object.
				Storage.Fnd.Date.Initialized:=True
			End use 
			
		End if 
		
	End use 
	
End if 

// Per process, and holding the one value Fnd_Date_EntryFilter carries between
//   keystroke events.
If (Fnd.Date=Null)
	Fnd.Date:=New object("EntryFilterValue"; "")
End if 
