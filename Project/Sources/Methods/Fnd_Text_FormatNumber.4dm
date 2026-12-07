//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_FormatNumber (string, format) --> Text

// Formats a numeric string (like a zip code or phone number).
//   Removes any dashes, "E"s, periods, etc. before formatting.

// Access: Shared

// Parameters: 
//   $theNumberToFormat_t : Text : The number as text
//   $theFormatToUse_t : Text : The format to use

// Returns: 
//   $theResult_t : Text : The formatted number

// Created by Dave Batton on May 11, 2004
// WBS 03 December 2024: Swap to var syntax for declarations
// Also corrected logic error of modifying $1
// ----------------------------------------------------

#DECLARE($theNumberToFormat_t : Text; $theFormatToUse_t : Text)->$theResult_t : Text

$theResult_t:=Replace string($theNumberToFormat_t; "E"; "")
$theResult_t:=Replace string($theResult_t; "-"; "")
$theResult_t:=Replace string($theResult_t; "."; "")
$theResult_t:=Replace string($theResult_t; "/"; "")
$theResult_t:=Replace string($theResult_t; "\\"; "")
$theResult_t:=Replace string($theResult_t; "+"; "")
$theResult_t:=Replace string($theResult_t; "*"; "")

$theResult_t:=String(Num($theResult_t); $theFormatToUse_t)