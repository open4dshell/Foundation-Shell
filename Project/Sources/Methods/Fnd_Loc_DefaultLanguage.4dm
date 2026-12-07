//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_DefaultLanguage --> Text

// The language to localize in when nothing has set one: from 4D's own
//   localization, English otherwise (Vincent Tournier, 2011-06-16).

// Access: Private

// Parameters:
//   None

// Returns:
//   $languageCode_t : Text : "FR", "DE" or "EN"

// Created by Wayne Stewart (Claude) on 2026-11-10 - FND-35
// ----------------------------------------------------

#DECLARE()->$languageCode_t : Text

Case of
	: (Get database localization="@fr@")
		$languageCode_t:="FR"

	: (Get database localization="@de@")
		$languageCode_t:="DE"

	Else
		$languageCode_t:="EN"
End case
