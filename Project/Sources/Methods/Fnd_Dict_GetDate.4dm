//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_GetDate (dict ID; key) --> Date

// Returns a date value from a dictionary given a key.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name

// Returns: 
//   $value_d : Date : The key's value

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text)->$value_d : Date

var $year_i; $month_i; $day_i : Integer
var $text_t : Text


$text_t:=Fnd_Dict_GetValue($dictionary_i; $key_t)

// Convert the text value back to a date
If ($text_t#"")
	$year_i:=Num(Substring($text_t; 1; 4))
	$month_i:=Num(Substring($text_t; 6; 2))
	$day_i:=Num(Substring($text_t; 9; 2))
	$value_d:=Add to date(!00-00-00!; $year_i; $month_i; $day_i)
End if 
