//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Sort","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Sort_AddField (->field{; position})

// Lets the developer add a field to the Sort dialog.  If a position isn't
//   specified, the field is added to the end of the list.

// Access: Shared

// Parameters: 
//   $field_ptr : Pointer : A pointer to the field to add
//   $inPosition_i : Longint : The position in which to add the item (optional)

// Returns: Nothing

// Created by Dave Batton on May 21, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($field_ptr : Pointer; $inPosition_i : Integer)

var $position_i : Integer


If (Count parameters>=2)
	$position_i:=$inPosition_i
Else 
	$position_i:=MAXLONG
End if 

If (Not(Is nil pointer($field_ptr)))
	Fnd_Sort_AddItem($position_i; ""; ""; $field_ptr)
End if 
