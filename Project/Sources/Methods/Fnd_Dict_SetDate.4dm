//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_SetDate (dict ID; key; date value)

// Assigns a date value to a dictionary given a key.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name
//   $value_d : Date : Value to store

// Returns: Nothing

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text; $value_d : Date)

var $text_t : Text


// Convert the date to a string in the YYYY-MM-DD format
$text_t:=String(Year of($value_d); "0000")+"-"+String(Month of($value_d); "00")+"-"+String(Day of($value_d); "00")

Fnd_Dict_SetValue($dictionary_i; $key_t; $text_t; Is date)
