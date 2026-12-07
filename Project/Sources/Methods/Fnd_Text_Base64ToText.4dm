//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_Base64ToText (text) --> Text

// Converts the Base64 encoded text back to ASCII text.

// Access: Shared

// Parameters: 
//   $textToDecode_t : Text : The text to decode

// Returns: 
//   $decodedText_t : Text : The decoded text

// Created by Dave Batton on Apr 10, 2005
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------
#DECLARE($textToDecode_t : Text)->$decodedText_t : Text

var $blob_x : Blob

TEXT TO BLOB($textToDecode_t; $blob_x; Mac text without length)

Fnd_Text_DecodeBase64Blob(->$blob_x)

$decodedText_t:=BLOB to text($blob_x; Mac text without length)