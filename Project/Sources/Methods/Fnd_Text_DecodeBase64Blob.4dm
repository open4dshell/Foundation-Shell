//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_DecodeBase64Blob (->blob)

// Converts the blob from Base64 back to the bytes it encodes.

// Whitespace inside the encoded text is ignored, so text produced by
//   Fnd_Text_EncodeBase64Blob decodes whatever line breaks it was wrapped with.

// Access: Shared

// Parameters:
//   $pPassedBlob : Pointer : A pointer to a blob

// Returns: Nothing

// Created by Dave Batton on Apr 10, 2005
// Based on code submitted to 4DToday.com by Peter Bozek.
// Modified by Dave Batton on Apr 10, 2005
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($pPassedBlob : Pointer)

var $encoded_t : Text

If (BLOB size($pPassedBlob->)>0)
	
	$encoded_t:=BLOB to text($pPassedBlob->; Mac text without length)
	
	$encoded_t:=Replace string($encoded_t; Char(Carriage return); "")
	$encoded_t:=Replace string($encoded_t; Char(Line feed); "")
	$encoded_t:=Replace string($encoded_t; Char(Tab); "")
	$encoded_t:=Replace string($encoded_t; " "; "")
	
	BASE64 DECODE($encoded_t; $pPassedBlob->)
	
End if 
