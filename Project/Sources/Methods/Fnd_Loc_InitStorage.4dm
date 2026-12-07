//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_InitStorage

// Makes Storage.Fnd.Loc: currentLanguage (a two-letter code, "" until it is
//   detected or set) and modules, a shared object keyed by lowercased module name
//   whose values are shared objects keyed by lowercased lookup code. Called by
//   Fnd_Loc_Init and by Fnd_Loc_LanguageCode, which may run before the module is
//   otherwise initialised. The properties are added one by one, so an object made
//   by an older Fnd_Loc_Init in the same session is completed rather than trusted.

// Access: Private

// Parameters:
//   None

// Returns:
//   Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10 - FND-35
// ----------------------------------------------------

Fnd_Init  // Makes Storage.Fnd

If (Storage.Fnd.Loc=Null)
	Use (Storage.Fnd)
		If (Storage.Fnd.Loc=Null)  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Loc:=New shared object
		End if
	End use
End if

If ((Storage.Fnd.Loc.currentLanguage=Null) || (Storage.Fnd.Loc.modules=Null))
	Use (Storage.Fnd.Loc)
		If (Storage.Fnd.Loc.currentLanguage=Null)
			Storage.Fnd.Loc.currentLanguage:=""
		End if
		If (Storage.Fnd.Loc.modules=Null)
			Storage.Fnd.Loc.modules:=New shared object
		End if
	End use
End if
