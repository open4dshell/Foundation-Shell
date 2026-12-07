//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_TextToBase64 (text) --> Text

// Converts the text to Base64.

// Access: Shared

// Parameters: 
//   $textToEncode_t : Text : The text to encode

// Returns: 
//   $theEncodedText_t : Text : The encoded text

// Created by Dave Batton on Apr 10, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($textToEncode_t : Text)->$theEncodedText_t : Text

var $blob_x : Blob

TEXT TO BLOB($textToEncode_t; $blob_x; Mac text without length)

Fnd_Text_EncodeBase64Blob(->$blob_x)

$theEncodedText_t:=BLOB to text($blob_x; Mac text without length)