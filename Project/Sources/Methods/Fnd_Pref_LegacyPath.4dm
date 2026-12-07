//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_LegacyPath --> Text

// Returns the path to the preferences file written by versions before the move
// to JSON: an Apple property list, named .plist on macOS and .xml on Windows.

// Read by Fnd_Pref_LoadLocalPrefs when there is no JSON file yet, so an
// installation converts itself the first time it runs. Nothing writes it any
// more, and it is left on disk rather than deleted so a downgrade still has
// something to read.

// Access: Private

// Parameters: None

// Returns:
//   $path_t : Text : The path to the legacy prefs file

// Created by Wayne Stewart (Claude) on 2026-08-14
//     Split from Fnd_Pref_Path, which is now the JSON file.
// ----------------------------------------------------

#DECLARE()->$path_t : Text

$path_t:=Fnd_Gen_GetDatabaseInfo("PrefsFolder")  // Get the path
$path_t:=$path_t+Fnd_Gen_GetDatabaseInfo("DatabaseName")  // Add the database name

If (Is Windows)  // Add the preferences extension.
	$path_t:=$path_t+".xml"

Else   // Mac OS X
	$path_t:=$path_t+".plist"

End if
