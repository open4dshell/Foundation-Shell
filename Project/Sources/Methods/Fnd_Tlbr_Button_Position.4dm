//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Position (button name; ->left; ->top; ->right; ->bottom)

// Returns the coordinates of the specified button.

// Access: Shared

// Parameters: 
//   $buttonName_t : Text : The name of the button
//   $left_ptr : Pointer : Longint to receive the left coordinate
//   $top_ptr : Pointer : Longint to receive the top coordinate
//   $right_ptr : Pointer : Longint to receive the right coordinate
//   $bottom_ptr : Pointer : Longint to receive the bottom coordinate

// Returns: Nothing

// Created by Dave Batton on Mar 13, 2005
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($buttonName_t : Text; $left_ptr : Pointer; $top_ptr : Pointer; $right_ptr : Pointer; $bottom_ptr : Pointer)

var $buttonNumber_i; $left_i; $top_i; $right_i; $bottom_i : Integer

Fnd_Tlbr_Init

$buttonNumber_i:=Fnd_Tlbr_Object_GetNumber($buttonName_t)

If ($buttonNumber_i>0)
	OBJECT GET COORDINATES(*; "Fnd_Tlbr_PictureButton"+String($buttonNumber_i)+"_i"; $left_i; $top_i; $right_i; $bottom_i)
	$left_ptr->:=$left_i
	$top_ptr->:=$top_i
	$right_ptr->:=$right_i
	$bottom_ptr->:=$bottom_i
	
Else 
	$left_ptr->:=0
	$top_ptr->:=0
	$right_ptr->:=0
	$bottom_ptr->:=0
End if 