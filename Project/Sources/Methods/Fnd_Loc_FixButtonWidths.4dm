//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_FixButtonWidths (->button1; ->button2{; ->buttonN})

// Adjusts all of the button widths of two or more _vertically_aligned_ buttons so
//   they all have the same left and right coordinates of the widest button
//   of the group.  Designed to be called after calling Fnd_Gen_ButtonText on
//   each of the buttons in the group.

// Access: Shared

// Parameters: 
//   $1 : Pointer : A pointer to a button
//   $2..$N : Pointer : More button pointers

// Returns: Nothing

// Created by Dave Batton on May 23, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// ==== BEGIN COMPILER DECLARATION BLOCK
// ---- 4D 20 R3 and later
#DECLARE( ...  : Pointer)
// ---- 4D 20 R2 and earlier
//C_POINTER(${1})
// ==== END COMPILER DECLARATION BLOCK
var $buttonNumber_i; $left_i; $top_i; $right_i; $bottom_i; $newLeft_i; $newRight_i : Integer

// Fnd_Loc_
// Start by finding the widest button in the group.
$newLeft_i:=0
$newRight_i:=0
For ($buttonNumber_i; 1; Count parameters)
	OBJECT GET COORDINATES(${$buttonNumber_i}->; $left_i; $top_i; $right_i; $bottom_i)
	If (($right_i-$left_i)>($newRight_i-$newLeft_i))
		$newLeft_i:=$left_i
		$newRight_i:=$right_i
	End if 
End for 

// Now adjust all of the buttons so they have the same left and right coordinates.
For ($buttonNumber_i; 1; Count parameters)
	OBJECT GET COORDINATES(${$buttonNumber_i}->; $left_i; $top_i; $right_i; $bottom_i)
	OBJECT MOVE(${$buttonNumber_i}->; $newLeft_i; $top_i; $newRight_i; $bottom_i; *)
End for 
