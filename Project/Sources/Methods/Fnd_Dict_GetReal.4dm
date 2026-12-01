//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_GetReal (dict ID; key) --> Real

// Returns a real value from a dictionary given a key

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name

// Returns: 
//   $value_r : Real : The key's value

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text)->$value_r : Real

var $text_t : Text


$text_t:=Fnd_Dict_GetValue($dictionary_i; $key_t)

// If the decimal separator is a comma, convert the period back to a comma
If (String(1/2)="0,5")
	$text_t:=Replace string($text_t; "."; ",")
End if 
$value_r:=Num($text_t)

