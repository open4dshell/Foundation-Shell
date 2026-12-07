//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_Path --> Text

// Returns the path to the preferences file (or at least where it should be).
// The file is JSON and is named the same on every platform; the plist and .xml
//   files earlier versions wrote are at Fnd_Pref_LegacyPath, which is read once
//   and converted when this one is not there yet.

// Access: Private

// Parameters: None

// Returns:
//   $path_t : Text : The path to the prefs file

// Created by Dave Batton on Sep 16, 2003
//Modified by: Walt Nelson (2/16/10) - added parameter *
// Mod by Wayne Stewart, (2021-04-14) - Rather than recalculate call Fnd_Gen_GetDatabaseInfo
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE()->$path_t : Text

$path_t:=Fnd_Gen_GetDatabaseInfo("PrefsFolder")  // Get the path
$path_t:=$path_t+Fnd_Gen_GetDatabaseInfo("DatabaseName")  // Add the database name

// The old pair of extensions existed to conform to each platform's norm for a
//   property list. JSON has one norm.
$path_t:=$path_t+".json"
