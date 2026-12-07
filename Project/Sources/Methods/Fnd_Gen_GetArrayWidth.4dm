//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_GetArrayWidth (->text array; font; size; style) --> Number

// Returns the width required to display the array text given the specified font settings.
// Only measures the text - does not take into account the object used to display the text.
// Basically this just measures the width of the longest element.

// Access: Shared

// Parameters: 
//   $array_ptr : Pointer : The text array to measure
//   $fontName_t : Text : The font name
//   $fontSize_i : Longint : The font size
//   $fontStyle_i : Longint : The font style

// Returns: 
//   $maxWidth_i : Longint : The width of the longest element

// Created by Dave Batton on Feb 27, 2005
// Modified by Dave Batton on Dec 4, 2005
//   Moved this from the Find component to the General component and changed it from Private to Protected.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($array_ptr : Pointer; $fontName_t : Text; $fontSize_i : Integer; $fontStyle_i : Integer)->$maxWidth_i : Integer

var $element_i; $elementWidth_i : Integer
var $text_t : Text


$maxWidth_i:=0

For ($element_i; 1; Size of array($array_ptr->))
	$text_t:=$array_ptr->{$element_i}
	$elementWidth_i:=Fnd_Ext_TextWidth($text_t; $fontName_t; $fontSize_i; $fontStyle_i)
	// Modified by: Walt Nelson (11/20/10)
	If ($elementWidth_i>$maxWidth_i)
		$maxWidth_i:=$elementWidth_i
	End if 
End for 

