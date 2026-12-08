//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Sort","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Sort_Direction ({direction}) --> Longint

// Allows the developer to set or get the currently selected sort direction.
// If a valid direction is specified, this routine will make it the default direction.

// Access: Shared

// Parameters: 
//   $desiredDirection_i : Longint : The desired sort direction (optional)
//       1 = ascending
//      -1 = descending

// Returns: 
//   $sortDirection_i : Longint : The current sort direction

// Created by Dave Batton on May 21, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($desiredDirection_i : Integer)->$sortDirection_i : Integer

Fnd_Sort_Init

If (Count parameters>=1)
	If (($desiredDirection_i=1) | ($desiredDirection_i=-1))
		Fnd.Sort.Direction_i:=$desiredDirection_i
	End if 
End if 

$sortDirection_i:=Fnd.Sort.Direction_i
