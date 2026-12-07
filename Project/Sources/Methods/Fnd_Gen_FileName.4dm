//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_FileName (path) --> Text

// Returns the file name from the full pathname.

// Access: Shared

// Parameters: 
//   $path_t : Text : A full pathname

// Returns: 
//   $fileName_t : Text : The file name at the end of the pathname

// Created by Dave Batton on Sep 16, 2003
// Mod by Wayne Stewart, (2021-04-05) - Use Folder separator constant
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

//; $directorySeparator_t)


//$directorySeparator_t:=folder separator

#DECLARE($path_t : Text)->$fileName_t : Text

$fileName_t:=Substring($path_t; (Fnd_Gen_PositionR(Folder separator; $path_t)+1))