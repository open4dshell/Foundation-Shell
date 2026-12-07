//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_LoadServerPrefs

// Loads the user's preferences from the database.
// Does not load the shared preferences, since we need to get those
//  when they're needed, since they may get changed by other users.
// Called from Fnd_Pref_LoadPrefs, which handles the semaphore.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 6, 2006
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $processName_t : Text
var $selection_es : cs.Fnd_PrefSelection
var $entity_e : cs.Fnd_PrefEntity
var $rows_c : Collection
var $row_o : Object

// We need to be careful not to access the data file if this is a local process.
$processName_t:=Current process name

If (($processName_t#"$@") && (ds["Fnd_Pref"]#Null))
	
	$selection_es:=ds.Fnd_Pref.query("Owner = :1"; String(Storage.Fnd.Pref.userName))
	
	// Read out of the entity selection before taking the lock, so the data
	//   access is not done holding it.
	$rows_c:=New collection
	
	For each ($entity_e; $selection_es)
		
		If ($entity_e.Name#"")
			$rows_c.push(New object("name"; $entity_e.Name; "type"; $entity_e.Type; "value"; $entity_e.Value))
		End if 
		
	End for each 
	
	// This runs before Fnd_Pref_LoadLocalPrefs and replaces what is held, which
	//   is what lets a local preference override a server one of the same name.
	Use (Storage.Fnd.Pref)
		Storage.Fnd.Pref.preferences:=New shared object
	End use 
	
	Use (Storage.Fnd.Pref.preferences)
		
		For each ($row_o; $rows_c)
			// Keyed on the lower-cased name so lookups ignore case.
			Storage.Fnd.Pref.preferences[Lowercase($row_o.name)]:=New shared object(\
				"name"; $row_o.name; \
				"type"; Num($row_o.type); \
				"value"; String($row_o.value); \
				"scope"; Fnd_Pref_Server; \
				"modified"; False)
		End for each 
		
	End use 
	
End if 
