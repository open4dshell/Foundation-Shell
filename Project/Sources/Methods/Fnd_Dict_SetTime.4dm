//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_SetTime (dict ID; key; time value)

// Assigns a time value to a dictionary given a key

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name
//   $value_time : Time : Value to store

// Returns: Nothing

// Created by Rob Laveaux
// Modified by Gary Boudreaux on Dec 22, 2008
//   Corrected description of data type of $3 in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text; $value_time : Time)

Fnd_Dict_SetValue($dictionary_i; $key_t; String($value_time; HH MM SS); Is time)
