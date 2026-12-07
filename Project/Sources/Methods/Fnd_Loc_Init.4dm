//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Init

// Makes Storage.Fnd.Loc (the string cache and the language) and builds Fnd.Loc, the per-process
//   state used by the localization routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 26, 2003
// Modified by Dave Batton on Jan 19, 2004
//   Updated to version 4.0.1.
//   No longer changes the value of <>Fnd_Loc_CurrentLanguage_t for the French
//      version of 4D.  This fixes some runtime bugs until we get it fully localized for French.
// Modified by Dave Batton on Jan 24, 2004
//   Updated to version 4.0.2.
// Modified by Dave Batton on May 19, 2004
//   Updated to version 4.0.3.
//   Enabled the tests for French and German.
//   Added initialization of the <>Fnd_Loc_Semaphore_t variable.
// Modified by Dave Batton on Dec 27, 2004
//   Removed the version number, since it's handled by the Fnd_Loc_Info method.
// Modified by : Vincent Tournier (6/16/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Loc_InitStorage

If (Length(String(Storage.Fnd.Loc.currentLanguage))#2)  // We may have already set it in Fnd_Loc_LanguageCode.
	Use (Storage.Fnd.Loc)
		Storage.Fnd.Loc.currentLanguage:=Fnd_Loc_DefaultLanguage
	End use 
End if 

If (Fnd.Loc=Null)  // So we only do this once per process.
	Fnd.Loc:=New object("SkipNextCheck_b"; False)  // The editor's own state is on its dialog's Form object.
End if 
