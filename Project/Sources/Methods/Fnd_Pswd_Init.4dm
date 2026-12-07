//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_Init

// Initializes the state used by the Fnd_Pswd routines. Every Fnd_Pswd method
//   calls it, so it runs often and is safe to repeat.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Mar 16, 2004
// Modified by Dave Batton on May 30, 2004
//   Updated the version number to 4.0.3.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Pswd_Info method.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

var $capabilities_o : Object

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Pswd=Null) || (Not(Bool(Storage.Fnd.Pswd.Initialized))))
	
	Fnd_Gen_RunCooperative("Fnd_Pswd_Localize")  // Reads the lists, which is not thread-safe
	
	// Read outside the lock, so only the assembly below holds it.
	$capabilities_o:=Fnd_FCS_VersionCapabilities
	
	Use (Storage.Fnd)
		
		// Re-tested inside the lock, because the test above is not one.
		If ((Storage.Fnd.Pswd=Null) || (Not(Bool(Storage.Fnd.Pswd.Initialized))))
			
			Storage.Fnd.Pswd:=New shared object
			
			Use (Storage.Fnd.Pswd)
				
				Storage.Fnd.Pswd.useUppercase:=True
				Storage.Fnd.Pswd.useLowercase:=True
				Storage.Fnd.Pswd.useNumbers:=True
				Storage.Fnd.Pswd.useSymbols:=True
				
				Storage.Fnd.Pswd.useCustom:=False
				Storage.Fnd.Pswd.customCharacters:=""
				
				// Every character this removes, written out. The exclusion used
				//   to be a case insensitive Replace string, so the old list of
				//   "l I 1 O 0" quietly took L, i and o with it. Matching is
				//   exact now, and the list says what it does.
				Storage.Fnd.Pswd.useExcluded:=True
				Storage.Fnd.Pswd.excludedCharacters:="lLIi1Oo0 "
				
				Storage.Fnd.Pswd.minLength:=12
				Storage.Fnd.Pswd.maxLength:=24
				Storage.Fnd.Pswd.minLengthLimit:=4
				Storage.Fnd.Pswd.maxLengthLimit:=64
				
				Storage.Fnd.Pswd.requireEachClass:=True
				
				// Was an interprocess variable holding one of two values chosen
				//   by Is Windows. Windows has rendered • for years.
				Storage.Fnd.Pswd.bulletCharacter:=Fnd_Pswd_BulletCharacter
				
				// Generate UUID gained a version parameter in 20 R10. Recorded
				//   here so Fnd_Pswd_RandomBelow builds its formula once.
				Storage.Fnd.Pswd.uuidTakesVersion:=$capabilities_o.uuidVersion
				
				// Written last, so a reader testing it sees a complete object.
				Storage.Fnd.Pswd.Initialized:=True
				
			End use 
			
		End if 
		
	End use 
	
End if 
