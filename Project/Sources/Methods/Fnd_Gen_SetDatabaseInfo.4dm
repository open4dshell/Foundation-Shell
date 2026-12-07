//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_SetDatabaseInfo (info type; value)

// Sets the specified database information value.

// Use the Fnd_Gen_GetDatabaseInfo to retrieve this information.

// Access: Shared

// Parameters:

//   $label_t : Text : The info type label

//   $value_t : Text : The info value

// Returns: Nothing

// Created by Dave Batton on Aug 27, 2003

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($label_t : Text; $value_t : Text)

Fnd_Gen_Init

Use (Storage.Fnd.Gen)
	Storage.Fnd.Gen[$label_t]:=$value_t
End use 
