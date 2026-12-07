//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_SaveServerPrefs

// Saves the user's server preferences to the data file.
// Called from Fnd_Pref_SavePrefs, which handles the semaphore.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 6, 2006
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $name_t; $key_t : Text
var $entry_o : Object

For each ($key_t; Storage.Fnd.Pref.preferences)
	
	$entry_o:=Storage.Fnd.Pref.preferences[$key_t]
	
	// The key is lower-cased; the row keeps the spelling last written.
	$name_t:=(Length(String($entry_o.name))>0) ? String($entry_o.name) : $key_t
	
	If (Bool($entry_o.modified))
		If ($name_t#"")  // Don't save a pref without a name.
			Fnd_Pref_SaveServerPreference(String(Storage.Fnd.Pref.userName); $name_t; Num($entry_o.type); String($entry_o.value); Num($entry_o.scope))
		End if 
	End if 
	
End for each 
