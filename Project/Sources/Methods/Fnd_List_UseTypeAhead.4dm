//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_UseTypeAhead ({$inBoolean_b : Boolean}) --> Boolean

// Reports whether type-ahead is enabled for lists, and optionally sets it.

// Getter and setter in one: called with no parameter it reports, called with one
//   it sets and then reports. The setting lives on Fnd.List, so it persists for
//   the session rather than the call.

// Access: Shared

// Parameters:
//   $inBoolean_b : Boolean : Turns type-ahead on or off (optional)

// Returns:
//   $typeAheadEnabled_b : Boolean : The setting after any change

// Created by Wayne Stewart (2019-11-13)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inBoolean_b : Boolean)->$typeAheadEnabled_b : Boolean

Fnd_List_Init

If (Count parameters=1)
	Fnd.List.useTypeAhead:=$inBoolean_b
End if 

$typeAheadEnabled_b:=Fnd.List.useTypeAhead
