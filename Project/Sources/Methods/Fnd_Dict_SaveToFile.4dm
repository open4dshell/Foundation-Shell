//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_SaveToFile (dict ID; path)

// Saves a dictionary as a file.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $filename_t : Text : Path to the file to create (or update)

// Returns: Nothing

// Created by Rob Laveaux
// Modified by Gary Boudreaux on Dec 22, 2008
//   Corrected description of data type of $2 in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $filename_t : Text)

Fnd_Dict_Save($dictionary_i; ->$filename_t)
