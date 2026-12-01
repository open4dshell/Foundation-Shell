//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_SizeArrayObject (->object; alignment{; form object name}) --> Number

// Sets the best size for an array based form object based on the contents it displays.
// Rather than using BEST OBJECT SIZE, we calculate the size the same way we
//   did before opening the dialog using the Fnd_Find_GetExtraWidth method.

// Access: Private

// Parameters: 
//   $object_ptr : Pointer : A pointer to the form object
//   $alignment_i : Longint : The alignment (side not to move)
//   $inObjectName_t : Text : The form object's name; when given it is used instead of the pointer (optional)

// Returns: 
//   $diffWidth_i : Longint : The increase in the button size

// Created by Dave Batton on Dec 5, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($object_ptr : Pointer; $alignment_i : Integer; $inObjectName_t : Text)->$diffWidth_i : Integer

var $left_i; $top_i; $right_i; $bottom_i : Integer
var $originalWidth_i; $newWidth_i; $bestWidth_i : Integer
var $byName_b : Boolean

$byName_b:=(Count parameters>=3)

If ($byName_b)
	OBJECT GET COORDINATES(*; $inObjectName_t; $left_i; $top_i; $right_i; $bottom_i)
	$bestWidth_i:=Fnd_Rec_BestPopupSize($object_ptr; $inObjectName_t)
Else 
	OBJECT GET COORDINATES($object_ptr->; $left_i; $top_i; $right_i; $bottom_i)
	$bestWidth_i:=Fnd_Rec_BestPopupSize($object_ptr)
End if 

$originalWidth_i:=$right_i-$left_i
$newWidth_i:=$originalWidth_i

If ($bestWidth_i>$originalWidth_i)
	$newWidth_i:=$bestWidth_i
Else 
	$newWidth_i:=$originalWidth_i
End if 

$diffWidth_i:=$newWidth_i-$originalWidth_i

Case of 
	: ($alignment_i=Align left)
		If ($byName_b)
			OBJECT MOVE(*; $inObjectName_t; 0; 0; $diffWidth_i; 0)
		Else 
			OBJECT MOVE($object_ptr->; 0; 0; $diffWidth_i; 0)
		End if 
	: ($alignment_i=Align right)
		If ($byName_b)
			OBJECT MOVE(*; $inObjectName_t; 0-$diffWidth_i; 0; $diffWidth_i; 0)
		Else 
			OBJECT MOVE($object_ptr->; 0-$diffWidth_i; 0; $diffWidth_i; 0)
		End if 
End case 
