//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_GetLongint (dict ID; key) --> Longint

// Returns a longint value from a dictionary given a key.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name

// Returns: 
//   $value_i : Longint : The key's value

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text)->$value_i : Integer

$value_i:=Num(Fnd_Dict_GetValue($dictionary_i; $key_t))
