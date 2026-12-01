//%attributes = {"invisible":true,"folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_Init

// Initialises the process and interprocess variables the Fnd_Art routines use.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Aug 28, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Removed the Fnd_Art_Initialized_b variable, since it's not used.
// Modified by Dave Batton on May 20, 2004
//   Updated the version number to 4.0.3.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Art_Info method.
// Modified by Wayne Stewart, 2018-04-16 - Remove call to Fnd_Gen_ComponentCheck
// Mod by Wayne Stewart, (2019-10-26) - Move to new object system
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Init  // All INIT methods need to start with this

If (Storage.Fnd.Art=Null)
	Use (Storage.Fnd)
		Storage.Fnd.Art:=New shared object(\
			"StartupProcessName"; "$Fnd_Art_StartupDialog"; \
			"AboutFormName"; "Fnd_Art_About"; \
			"StartupFormName"; "Fnd_Art_StartupDialog"; \
			"WindowReference"; -1; \
			"versionHistory"; ""\
			)
	End use 
	
	Fnd_Art_Localize
	
End if 

