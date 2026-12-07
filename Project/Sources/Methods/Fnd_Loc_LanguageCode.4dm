//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_LanguageCode ({code}) --> Text

// If no parameters are passed, this routine returns the current language
//   code that Foundation is using for localization.  If a language code is
//   passed to this routine, it's set as the new localization code.

// Access: Shared

// Parameters: 
//   $inCode_t : Text : The language code to use (optional)

// Returns: 
//   $languageCode_t : Text : The current langauge code

// Created by Dave Batton on Jan 24, 2004
// Modified by : Vincent Tournier (6/16/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($inCode_t : Text)->$languageCode_t : Text

Fnd_Loc_InitStorage  // Not Fnd_Loc_Init: this may run before the module is otherwise initialised.

If (Count parameters>=1)
	Use (Storage.Fnd.Loc)
		Storage.Fnd.Loc.currentLanguage:=$inCode_t
	End use 
	Fnd_Gen_RunCooperative("Fnd_Menu_UpdateResources")
	
Else 
	If (String(Storage.Fnd.Loc.currentLanguage)="")
		Use (Storage.Fnd.Loc)
			Storage.Fnd.Loc.currentLanguage:=Fnd_Loc_DefaultLanguage
		End use 
	End if 
End if 

$languageCode_t:=String(Storage.Fnd.Loc.currentLanguage)
