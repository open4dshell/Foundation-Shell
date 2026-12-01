//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_SaveToBlob (dict ID; ->blob)

// Saves a dictionary as a blob.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $destination_ptr : Pointer : Blob to store dictionary

// Returns: Nothing

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $destination_ptr : Pointer)

Fnd_Dict_Save($dictionary_i; $destination_ptr)
