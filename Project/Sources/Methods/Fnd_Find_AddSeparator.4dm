//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Find_AddSeparator ({position})


// Adds a separator line to the list of searchable fields.


// Access: Shared


// Parameters: 

//   $inPosition_i : Longint : Position of the separator (optional)


// Returns: Nothing


// Created by Dave Batton on Jul 20, 2003

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inPosition_i : Integer)

var $position_i : Integer

If (Count parameters>=1)
	$position_i:=$inPosition_i
Else 
	$position_i:=MAXLONG
End if 

Fnd_Find_AddItem($position_i; "-"; "")