//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: PrefsPut (pref name; pref value)

// Allows an older Foundation based database to use the new Fnd_Pref routines.
// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $prefName_t : Text : The preference name
//   $prefValue_t : Text : The value to set

// Returns: None

// Created by Dave Batton on Feb 22, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($prefName_t : Text; $prefValue_t : Text)

Fnd_Cmpt_Init

Fnd_Pref_SetText($prefName_t; $prefValue_t)