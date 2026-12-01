//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Find_AddMultiField (->array of field ptrs; label{; position})


// Lets the developer add one item for searching multiple fields.


// Access: Shared


// Parameters: 

//   $field_ptr : Pointer : A pointer to an array of pointers

//   $label_t : Text : The label for the popup item

//   $inPosition_i : Longint : The position in which to add the first item (optional)


// Returns: Nothing


// Created by Dave Batton on Jul 21, 2003

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($field_ptr : Pointer; $label_t : Text; $inPosition_i : Integer)

var $position_i : Integer


If (Count parameters>=3)
	$position_i:=$inPosition_i
Else 
	$position_i:=MAXLONG
End if 

Fnd_Find_AddItem($position_i; $label_t; ""; $field_ptr; Pointer array)