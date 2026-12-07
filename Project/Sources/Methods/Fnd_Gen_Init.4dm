//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_Init

// Builds Storage.Fnd.Gen (the session state) and the per-process variables used by the Fnd_Gen routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 21, 2003
// Modified by Dave Batton on Jan 20, 2004
//   Updated to version 4.0.1.
// Modified by Dave Batton on Jan 24, 2004
//   Updated to version 4.0.2.
//   Doesn't change the timeout value if it already has a value.
// Modified by Dave Batton on May 23, 2004
//   Updated the version number to 4.0.3.
//   Added the <>Fnd_Gen_GetStrSemaphore_t semaphore initialization.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Gen_Info method.
// Modified by Dave Batton on Feb 7, 2006
//   Now mentions the version number of the Foundation Extras component that's required.
//   Changed the line where <>Fnd_Gen_Initialized_b gets set to True.
// Mod by Wayne Stewart, (2021-04-05) - Removed Registration requirement
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-07 - Thread-safe: the once per session setup moved to Fnd_Gen_Load
// ----------------------------------------------------

var $name_t : Text

Fnd_Init  // All Init methods need to start with this

// Built first, so every Fnd_Gen routine called below (and any caller of this one) finds it.
If (Fnd.Gen=Null)  // So we only do this once per process.
	Fnd.Gen:=New object
	Fnd.Gen.CurrentFormType_i:=0  // 0 = Fnd_Gen_UnknownForm (don't use constant here)
	Fnd.Gen.ProcessLaunched_b:=False
	Fnd.Gen.CurrentTable_ptr:=Null  // A nil pointer is held as Null on an object.
	Fnd.Gen.Field_ptr:=Null
	Fnd.Gen.Result_i:=0
	Fnd.Gen.Result_t:=""
	Fnd.Gen.Left_i:=0
	Fnd.Gen.Top_i:=0
	Fnd.Gen.Right_i:=0
	Fnd.Gen.Bottom_i:=0
End if 

If (Storage.Fnd.Gen=Null)  // Make certain we only do this once
	// Known from the start, so a process that arrives while Fnd_Gen_Load is still running does not read a blank name.
	$name_t:=Fnd_Gen_FileName(Structure file(*))
	
	If (Position("."; $name_t)>0)
		$name_t:=Substring($name_t; 1; Position("."; $name_t)-1)
	End if 
	
	Use (Storage.Fnd)
		If (Storage.Fnd.Gen=Null)  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Gen:=New shared object(\
				"Initialized"; False; \
				"initializing"; False; \
				"runningInHost"; False; \
				"quitting"; False; \
				"menuName"; ""; \
				"waitToContinue"; False; \
				"DatabaseName"; $name_t; \
				"PrefsFolder"; Get 4D folder(Active 4D Folder)+$name_t+Folder separator)
		End if 
	End use 
End if 

// The two lists are added separately, so an object made by an older Fnd_Gen_Init in
//   the same session (a reload in development) is completed rather than trusted.
If ((Storage.Fnd.Gen.installedComponents=Null) || (Storage.Fnd.Gen.unavailableComponents=Null))
	Use (Storage.Fnd.Gen)
		If (Storage.Fnd.Gen.installedComponents=Null)
			Storage.Fnd.Gen.installedComponents:=New shared collection
		End if 
		If (Storage.Fnd.Gen.unavailableComponents=Null)
			Storage.Fnd.Gen.unavailableComponents:=New shared collection
		End if 
	End use 
End if

If (Not(Bool(Storage.Fnd.Gen.Initialized)))  // So we only do this once per session.
	Fnd_Gen_RunLoader("Gen")
End if 
