//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_FixLabelWidths (->form object; ->enterable object{; ..repeat..}) or the same by object name

// Used for aligning one or more sets of labels and enterable fields.
// Start by localizing the label text. Then pass a pointer to it and the field
//   next to it to this routine.  This routine will properly size the label for
//   its new text, and move the left side of the associated field so that
//  it remains an equal distance from the label as it appears on the form.
// If you pass multiple label/field sets to this routine, it will adjust them
//   so they all work with the longest label text width.

// Access: Shared

// Parameters: 
//   $1, $3, $5, etc. : Variant : The label to adjust, by pointer or by object name
//   $2, $4, $6, etc. : Variant : The field to its right, by pointer or by object name

// Returns: Nothing

// Created by Dave Batton on May 23, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// ==== BEGIN COMPILER DECLARATION BLOCK
// ---- 4D 20 R3 and later
#DECLARE( ...  : Variant)
// ---- 4D 20 R2 and earlier
//C_VARIANT(${1})
// ==== END COMPILER DECLARATION BLOCK
var $longest_i; $objectNumber_i; $newLeft_i; $newRight_i; $difference_i : Integer
var $width_i; $height_i; $left_i; $top_i; $right_i; $bottom_i : Integer
var $object_ptr : Pointer
var $objectName_t : Text
var $byName_b : Boolean


$longest_i:=0
For ($objectNumber_i; 1; Count parameters; 2)
	$byName_b:=(Value type(${$objectNumber_i})=Is text)
	If ($byName_b)
		$objectName_t:=${$objectNumber_i}
		OBJECT GET BEST SIZE(*; $objectName_t; $width_i; $height_i)
	Else 
		$object_ptr:=${$objectNumber_i}
		OBJECT GET BEST SIZE($object_ptr->; $width_i; $height_i)
	End if 
	If ($width_i>$longest_i)
		$longest_i:=$width_i
	End if 
End for 


$byName_b:=(Value type($1)=Is text)
If ($byName_b)
	$objectName_t:=$1
	OBJECT GET COORDINATES(*; $objectName_t; $left_i; $top_i; $right_i; $bottom_i)
Else 
	$object_ptr:=$1
	OBJECT GET COORDINATES($object_ptr->; $left_i; $top_i; $right_i; $bottom_i)
End if 
$newRight_i:=$left_i+$longest_i
$difference_i:=$newRight_i-$right_i

For ($objectNumber_i; 1; Count parameters; 2)
	$byName_b:=(Value type(${$objectNumber_i})=Is text)
	If ($byName_b)
		$objectName_t:=${$objectNumber_i}
		OBJECT GET COORDINATES(*; $objectName_t; $left_i; $top_i; $right_i; $bottom_i)
		OBJECT MOVE(*; $objectName_t; $left_i; $top_i; $newRight_i; $bottom_i; *)  // Apply the new right.
	Else 
		$object_ptr:=${$objectNumber_i}
		OBJECT GET COORDINATES($object_ptr->; $left_i; $top_i; $right_i; $bottom_i)
		OBJECT MOVE($object_ptr->; $left_i; $top_i; $newRight_i; $bottom_i; *)  // Apply the new right.
	End if 
End for 


$byName_b:=(Value type($2)=Is text)
If ($byName_b)
	$objectName_t:=$2
	OBJECT GET COORDINATES(*; $objectName_t; $left_i; $top_i; $right_i; $bottom_i)
Else 
	$object_ptr:=$2
	OBJECT GET COORDINATES($object_ptr->; $left_i; $top_i; $right_i; $bottom_i)
End if 
$newLeft_i:=$left_i+$difference_i

For ($objectNumber_i; 2; Count parameters; 2)
	$byName_b:=(Value type(${$objectNumber_i})=Is text)
	If ($byName_b)
		$objectName_t:=${$objectNumber_i}
		OBJECT GET COORDINATES(*; $objectName_t; $left_i; $top_i; $right_i; $bottom_i)
		OBJECT MOVE(*; $objectName_t; $newLeft_i; $top_i; $right_i; $bottom_i; *)
	Else 
		$object_ptr:=${$objectNumber_i}
		OBJECT GET COORDINATES($object_ptr->; $left_i; $top_i; $right_i; $bottom_i)
		OBJECT MOVE($object_ptr->; $newLeft_i; $top_i; $right_i; $bottom_i; *)
	End if 
End for 
