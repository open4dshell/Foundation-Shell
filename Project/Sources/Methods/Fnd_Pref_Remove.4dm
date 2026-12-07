//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_Remove (name{; scope}) --> Boolean

// Deletes a preference. Returns True if there was one to delete.

// The scope says where to delete from, which is not what it means on a getter -
//   there it only says where to store a default. It is a constant or a label:

//   Fnd_Pref_Local, Fnd_Pref_Server : Storage.Fnd.Pref, and for a server
//     preference the [Fnd_Pref] row that goes with it
//   Fnd_Pref_Shared : the [Fnd_Pref] row owned by Fnd_Pref_SharedName
//   a label : the [Fnd_Pref] row owned by that label

// Local and Server name the same slot. The store holds one entry per name and
//   the scope is a property of it, so a name cannot be local and server at once,
//   and either constant removes whichever it is. Whether the row goes too is
//   decided by the scope that was stored, not by the one asked for.

// A local or server preference is gone from memory at once and out of the file
//   at the next Fnd_Pref_SavePrefs. A shared or labelled one is gone from the
//   data file immediately, as writing one is.

// Access: Shared

// Parameters:
//   $itemName_t : Text : The name of the preference item
//   $inItemScope_v : Variant : Where to delete from - a scope constant or a label (optional)

// Returns:
//   $removed_b : Boolean : True if a preference was deleted

// Created by Wayne Stewart (Claude) on 2026-08-14
//     The module has never had a delete at any scope; the preferences editor
//     needs one, and it belongs here rather than in a form.
// ----------------------------------------------------

#DECLARE($itemName_t : Text; $inItemScope_v : Variant)->$removed_b : Boolean

var $itemScope_v : Variant
var $entry_o : Object
var $selection_es : cs.Fnd_PrefSelection

$removed_b:=False

If (Count parameters>=2)
	$itemScope_v:=$inItemScope_v
Else
	$itemScope_v:=Fnd_Pref_Local
End if

// A preference with no name was never stored - Fnd_Pref_SetValue drops those -
//   so there is nothing to remove and nothing to complain about.
If ($itemName_t="")
	return
End if

Fnd_Pref_Init

If (Not(Semaphore(Fnd_Pref_Semaphore; Fnd_Pref_SemaphoreTimeout)))

	Case of
			// Queried and dropped here rather than through the class's
			//   removeNamed. Fnd_Pref is a DataClass extension for the host's
			//   table, so every host carries its own copy and a component
			//   cannot assume the host has one; plain ORDA needs nothing but
			//   the table.
		: (Value type($itemScope_v)=Is text)
			If (ds["Fnd_Pref"]#Null)
				$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; String($itemScope_v); $itemName_t)
				$removed_b:=($selection_es.length>0)
				$selection_es.drop()
			End if

		: (Num($itemScope_v)=Fnd_Pref_Shared)
			If (ds["Fnd_Pref"]#Null)
				$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; Fnd_Pref_SharedName; $itemName_t)
				$removed_b:=($selection_es.length>0)
				$selection_es.drop()
			End if

		Else
			$entry_o:=Storage.Fnd.Pref.preferences[Lowercase($itemName_t)]

			If ($entry_o#Null)

				// A server preference has a row under the user name as well as
				//   its place in the store, and both go. A local one has no row
				//   to remove: if it was ever a server preference, the demotion
				//   already dropped the row at the following save.
				If (Num($entry_o.scope)=Fnd_Pref_Server)
					Fnd_Pref_SaveServerPreference(Fnd_Pref_UserName; $itemName_t; Num($entry_o.type); String($entry_o.value); Fnd_Pref_Local)
				End if

				// One key, where it used to be five arrays cut at one index -
				//   and a cut that missed one of them silently reassigned every
				//   value below the hole to the wrong name.
				Use (Storage.Fnd.Pref.preferences)
					OB REMOVE(Storage.Fnd.Pref.preferences; Lowercase($itemName_t))
				End use

				$removed_b:=True
			End if

	End case

	CLEAR SEMAPHORE(Fnd_Pref_Semaphore)

Else
	Fnd_Gen_BugAlert(Current method name; "Timed-out waiting for the semaphore.")
End if
