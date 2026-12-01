//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_LoadFromBlob (->blob) --> Longint

// Loads a dictionary from a BLOB.

// Access: Shared

// Parameters: 
//   $source_ptr : Pointer : Dictionary as blob

// Returns: 
//   $dictionary_i : Longint : Dictionary ID

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($source_ptr : Pointer)->$dictionary_i : Integer

$dictionary_i:=Fnd_Dict_Load($source_ptr)
