//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Find_AddCustom (label; method name{; position})


// Adds a custom field to the search dialog.


// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: 

//   $label_t : Text : The label to use

//   $method_t : Text : The method to call

//   $inPosition_i : Longint : The position (optional)


// Returns: Nothing


// Created by Dave Batton on Jul 19, 2003

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($label_t : Text; $method_t : Text; $inPosition_i : Integer)

var $position_i : Integer
var $null_ptr : Pointer


If (Count parameters>=3)
	$position_i:=$inPosition_i
Else 
	$position_i:=MAXLONG
End if 

Fnd_Find_AddItem($position_i; $label_t; $method_t)