//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_PrefsGet (pref name) --> Text

// Gets a value from the user preferences if the Fnd_Pref component is available.

// Access: Private

// Parameters: 
//   $prefName_t : Text : The preference name

// Returns: 
//   $prefValue_t : Text : The saved value

// Created by Dave Batton on Nov 6, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($prefName_t : Text)->$prefValue_t : Text

$prefValue_t:=Fnd_Pref_GetText($prefName_t; "")

