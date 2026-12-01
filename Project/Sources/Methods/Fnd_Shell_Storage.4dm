//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_Storage -> $storage_t

// Returns the Storage.Fnd shared object as indented JSON, to inspect Foundation's state.

// Access: Shared

// Parameters: None

// Returns: 
//   $storage_t : Text : The current state of the Storage.Fnd shared object

// Created by Wayne Stewart
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$storage_t : Text

Fnd_Init

$storage_t:=JSON Stringify(Storage.Fnd; *)


