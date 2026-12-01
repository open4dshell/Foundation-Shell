//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_ItemCount (dict ID) --> Number

// Returns the number of items in a dictionary.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID

// Returns: 
//   $count_i : Longint : Item count

// Created by Rob Laveaux
// Modified by Gary Boudreaux on Dec 22, 2008
//   Corrected description of $1 in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer)->$count_i : Integer

Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	$count_i:=Size of array(<>Fnd_Dict_Keys_at{$dictionary_i})
End if 

Fnd_Dict_LockInternalState(False)
