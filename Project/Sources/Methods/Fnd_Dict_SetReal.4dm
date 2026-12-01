//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_SetReal (dict ID; key; real value)

// Assigns a real value to a dictionary given a key

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name
//   $value_r : Real : Value to store

// Returns: Nothing

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text; $value_r : Real)

var $text_t : Text


// Convert the real to a text and make sure the period is used as a decimal separator
$text_t:=String($value_r)
If (String(1/2)="0,5")
	$text_t:=Replace string($text_t; ","; ".")
End if 

Fnd_Dict_SetValue($dictionary_i; $key_t; $text_t; Is real)
