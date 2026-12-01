//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_LoadFromFile (path) --> Longint

// Loads a dictionary from a file.

// Access: Shared

// Parameters: 
//   $filename_t : Text : File path

// Returns: 
//   $dictionary_i : Longint : Dictionary ID

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($filename_t : Text)->$dictionary_i : Integer

$dictionary_i:=Fnd_Dict_Load(->$filename_t)
