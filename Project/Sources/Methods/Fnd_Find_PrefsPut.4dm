//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_PrefsPut (pref name; text value)

// Adds an item to the user's preferences if the Fnd_Pref component is available.

// Access: Private

// Parameters: 
//   $name_t : Text : The preference name
//   $value_t : Text : The value to store

// Returns: Nothing

// Created by Dave Batton on Nov 6, 2004
// Modified by Dave Batton on Dec 14, 2005
//   Quote characters in the value are now encoded so they'll get past the EXECUTE statement.
// Mod by Wayne Stewart, (2021-04-13) - Removed Fnd_Gen_ComponentAvailable check
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($name_t : Text; $value_t : Text)

Fnd_Pref_SetText($name_t; $value_t)
