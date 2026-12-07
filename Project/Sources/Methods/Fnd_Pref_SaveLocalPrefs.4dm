//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_SaveLocalPrefs

// Writes the preferences file to disk, as JSON.
// Called from Fnd_Pref_SavePrefs, which handles the semaphore.

// The file is an object of preferences keyed by name, each holding the 4D type
// code it was stored under and its value in the JSON type that matches:

//   {
//     "format": 1,
//     "preferences": {
//       "Fnd_Nav: Open at Startup": { "type": 6,  "value": true },
//       "Fnd_Out: Columns":         { "type": 38, "value": { "width": 90 } },
//       "Fnd_Nav: Palette Window":  { "type": -1, "value": "10, 20, 310, 220" }
//     }
//   }

// The type is recorded because JSON cannot tell a long integer from a real, and
// because a window - type -1 - has no JSON equivalent at all.

// Only the local preferences are written. The server and shared ones live in
// [Fnd_Pref], and a labelled one never reaches the arrays.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 16, 2003
// Modified by Dave Batton on Nov 8, 2004
//   Fixed a bug that could cause a preference item with no name to be saved to the file.
// Modified by Dave Batton on Dec 13, 2005
//   Now calls the new Fnd_Pref_Iso2Utf8 routine to create valid UTF-8 files.
// Renamed this method from Fnd_Pref_SavePrefs to Fnd_Pref_SaveLocalPrefs.
// Removed the ALERT at the end.
// Modified by Dave Batton on Feb 7, 2006
//   Added support for real number variables.
//   Changed the error handler from Fnd_Gen_DummyMethod to Fnd_Pref_DummyMethod.
// Modified by Ed Heckman, October 27, 2015
// Mod by Wayne Stewart, (2019-10-30) - Removed Fnd_Gen_Platform
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $name_t; $key_t; $value_t : Text
var $contents_o; $preferences_o; $entry_o; $stored_o : Object
var $type_i : Integer

// Fnd_Pref_LoadLocalPrefs alongside has always guarded this way, and without
//   the same guard here the For each below iterates Null and raises 314.
If (Bool(Storage.Fnd.Pref.Initialized))
	
	Error:=0
	
	$preferences_o:=New object
	
	For each ($key_t; Storage.Fnd.Pref.preferences)
		
		$stored_o:=Storage.Fnd.Pref.preferences[$key_t]
		
		// The key is lower-cased; the file keeps the spelling last written.
		$name_t:=(Length(String($stored_o.name))>0) ? String($stored_o.name) : $key_t
		
		If (Num($stored_o.scope)=Fnd_Pref_Local)  // We're only saving the local preferences.
			
			If ($name_t#"")  // DB041108 - Don't save a pref without a name.
				
				$type_i:=Num($stored_o.type)
				$value_t:=String($stored_o.value)
				$entry_o:=New object("type"; $type_i)
				
				// The arrays hold every value as text. Here is the one place it
				//   becomes what it actually is, so the file needs no escaping of
				//   its own and a line ending or an accent survives verbatim.
				Case of 
					: ($type_i=Is text)
						$entry_o.value:=$value_t
						
					: ($type_i=Is longint)
						$entry_o.value:=Num($value_t)
						
					: ($type_i=Is real)
						$entry_o.value:=Num($value_t)
						
					: ($type_i=Is boolean)
						$entry_o.value:=($value_t="true")
						
					: ($type_i=Is object)
						$entry_o.value:=JSON Parse($value_t)
						
					: ($type_i=-1)  // A window, which JSON has no type for.
						$entry_o.value:=$value_t
						
					Else 
						Fnd_Gen_BugAlert(Current method name; "An unexpected data type was set for the \""+$name_t+"\" preference.")
						$entry_o:=Null
				End case 
				
				If ($entry_o#Null)
					$preferences_o[$name_t]:=$entry_o
				End if 
				
			End if 
			
		End if 
		
	End for each 
	
	$contents_o:=New object("format"; Fnd_Pref_FileFormat; "preferences"; $preferences_o)
	
	// UTF-8 once, and asked for rather than assumed. The old writer declared UTF-8
	//   in the XML header and then hand-expanded every character above 127 into its
	//   two UTF-8 bytes first, which 4D encoded again on the way out - so an accent
	//   was written doubled and read back doubled.
	// The break mode only reaches the line endings JSON Stringify puts between its
	//   own lines - one inside a value is escaped as \n by then - so LF is a choice
	//   about how the file diffs, not about what it holds. Fnd_FCS_BuildComponent
	//   writes the same way.
	// Fnd_Pref_Path is a platform path in 4D's own syntax, which these commands take
	//   and File() would want converting first.
	TEXT TO DOCUMENT(Fnd_Pref_Path; JSON Stringify($contents_o; *); "UTF-8"; Document with LF)
	
	// The old writer set Error to 1 when Create document failed, and
	//   Fnd_Pref_SavePrefs still alerts on a non-zero Error. Nothing here sets it,
	//   so without this a preferences file that could not be written would fail
	//   silently. This does not catch every way a write can go wrong - only that
	//   nothing arrived - which is what the original caught too.
	If (Test path name(Fnd_Pref_Path)#Is a document)
		Error:=1
	End if 
	
Else 
	// Named rather than Current method name, which Fnd_Gen_BugAlert's header
	//   warns does not survive being run as a component.
	Fnd_Gen_BugAlert("Fnd_Pref_SaveLocalPrefs"; "This method should not be called directly.")
	Error:=1  // nothing was written
	
End if 
