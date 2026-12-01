//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_SetBestFontSize (object name; starting font size)

// Modifies the object so the text fits within the current object size.
// Goes down from the starting font size.

// Access: Shared

// Parameters: 
//   $objectName_t : Text : The form object name
//   $startingFontSize_i : Longint : The largest possible size

// Returns: Nothing

// Created by Dave Batton on Sep 3, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($objectName_t : Text; $startingFontSize_i : Integer)

var $fontSize_i; $bestWidth_i; $bestHeight_i; $objectWidth_i; $left_i; $top_i; $right_i; $bottom_i : Integer

$fontSize_i:=$startingFontSize_i+1

OBJECT GET COORDINATES(*; $objectName_t; $left_i; $top_i; $right_i; $bottom_i)
$objectWidth_i:=$right_i-$left_i-1  // -1 is our safety factor.

Repeat 
	$fontSize_i:=$fontSize_i-1
	OBJECT SET FONT SIZE(*; $objectName_t; $fontSize_i)
	OBJECT GET BEST SIZE(*; $objectName_t; $bestWidth_i; $bestHeight_i)
Until ($bestWidth_i<=$objectWidth_i)

OBJECT SET FONT SIZE(*; $objectName_t; $fontSize_i)
