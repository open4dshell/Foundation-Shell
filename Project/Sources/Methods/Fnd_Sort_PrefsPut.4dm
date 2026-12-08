//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Sort","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Sort_PrefsPut (pref name; text value)

// Adds an item to the user's preferences if the Fnd_Pref component is available.

// Access: Private

// Parameters: 
//   $prefName_t : Text : The preference name
//   $textValue_t : Text : The value to store

// Returns: Nothing

// Created by Dave Batton on Nov 6, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


//If (Fnd_Gen_ComponentAvailable("Fnd_Pref"))
//EXECUTE METHOD("Fnd_Pref_SetText"; *; $1; $2)
//End if 

#DECLARE($prefName_t : Text; $textValue_t : Text)

Fnd_Pref_SetText($prefName_t; $textValue_t)