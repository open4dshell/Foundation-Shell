//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_SetBoolean (dict ID; key; Boolean value)

// Assigns a Boolean value to a dictionary given a key.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name
//   $value_i : Boolean : Value to store

// Returns: Nothing

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text; $value_i : Boolean)

Fnd_Dict_SetValue($dictionary_i; $key_t; String(Num($value_i); "True;;False"); Is boolean)
