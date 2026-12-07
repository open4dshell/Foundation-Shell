//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_PadSpaces (text; length)

// Pads the passed text with spaces.  If the length of the text is greater than
//   the length paramter, it will be truncated.

// Access: Shared

// Parameters: 
//   $inText_t : Text : The text to pad
//   $length_t : Longint : The desired length

// Returns: 
//   $text_t : Text : The modified text

// Created by Dave Batton on May 21, 2004
// Modified by Gary Boudreaux on Dec 21, 2008
//   Corrected notation of parameter $2 in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inText_t : Text; $length_t : Integer)->$text_t : Text

$text_t:=$inText_t

$text_t:=$text_t+(" "*($length_t-Length($text_t)))
$text_t:=Substring($text_t; 1; $length_t)

