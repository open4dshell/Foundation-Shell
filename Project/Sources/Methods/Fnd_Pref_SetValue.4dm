//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_SetValue (name; type; value; scope)

// Adds a preference item to Storage.Fnd.Pref.  Doesn't check the semaphore.
//   We assume the calling process has done that, since this method
//   is only called internally by other Fnd_Pref routines.
// Assumes Fnd_Pref_Init has been called.

// The scope is either one of the three constants or a label. A label is an
//   owner name in [Fnd_Pref] chosen by the caller, written through at once and
//   never held in the arrays, exactly as Fnd_Pref_Shared is.

// Access: Private

// Parameters:
//   $prefName_t : Text : The name of the preference item
//   $prefType_i : Longint : The variable type
//   $prefValue_t : Text : The value to save as text
//   $prefScope_v : Variant : Fnd_Pref_Local, Fnd_Pref_Server, Fnd_Pref_Shared, or a label

// Returns: Nothing

// Created by Dave Batton on Dec 12, 2003
// Modified by Dave Batton on Nov 6, 2004
//   Added a test so we'll ignore preferences with blank names.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($prefName_t : Text; $prefType_i : Integer; $prefValue_t : Text; $prefScope_v : Variant)

If ($prefName_t#"")  // DB041106 - Added this test.
	
	Case of 
			
			// A label is its own owner. The scope handed on is Fnd_Pref_Shared
			//   because that parameter only tells Fnd_Pref_SaveServerPreference
			//   to write rather than delete; the owner is what places the row.
		: (Value type($prefScope_v)=Is text)
			Fnd_Pref_SaveServerPreference(String($prefScope_v); $prefName_t; $prefType_i; $prefValue_t; Fnd_Pref_Shared)
			
		: (Num($prefScope_v)=Fnd_Pref_Shared)
			Fnd_Pref_SaveServerPreference(Fnd_Pref_SharedName; $prefName_t; $prefType_i; $prefValue_t; Num($prefScope_v))
			
		Else 
			
			// The whole entry is replaced rather than its fields assigned one at
			//   a time. Use locks the object being modified, not its parent, so
			//   editing an entry in place would mean a second Use inside this
			//   one; and a name, type, value and scope written together cannot
			//   be seen half updated by another process.
			//   The key is the lower-cased name so that lookups ignore case,
			//   as Find in array did; "name" keeps the spelling last written.
			Use (Storage.Fnd.Pref.preferences)
				Storage.Fnd.Pref.preferences[Lowercase($prefName_t)]:=New shared object(\
					"name"; $prefName_t; \
					"type"; $prefType_i; \
					"value"; $prefValue_t; \
					"scope"; Num($prefScope_v); \
					"modified"; True)
			End use 
			
	End case 
	
End if 
