//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_GetDatabaseInfo (info type) --> Text

// Gets the specified database information value.
// Use the Fnd_Gen_SetDatabaseInfo to set this information.

// Access: Shared

// Parameters: 
//   $label_t : Text : The info type label

// Returns: 
//   $value_t : Text : The value

// Created by Dave Batton on Aug 27, 2003
// Mod by Wayne Stewart, (2021-04-05) - 
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($label_t : Text)->$value_t : Text

var $element_t : Integer


Fnd_Gen_Init

$value_t:=""

If (Storage.Fnd.Gen[$label_t]#Null)
	$value_t:=Storage.Fnd.Gen[$label_t]
End if 
