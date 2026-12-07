//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_RegG_Format (MD5; format) --> Text

// Returns an unlock code by formatting the MD5 value using the specified format.
// The # characters in the format string are replaced by characters from the MD5.
// This method is identical to Fnd_Reg_Format.

// Example:
//   Input: ("35bf6fd6b73c1e29ac15a50316c4cc6c";"Test ###-##/###*")
//   Output: "Test 35b-f6/fd6*"

// Access: Private

// Parameters: 
//   $md5_t : Text : An MD5 value
//   $inFormat_t : Text : A format description

// Returns: 
//   $format_t : Text : The formatted value

// Created by Dave Batton on Mar 6, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($md5_t : Text; $inFormat_t : Text)->$format_t : Text

var $formatPosition_i; $md5Position_i : Integer

$format_t:=$inFormat_t

$md5Position_i:=1

For ($formatPosition_i; 1; Length($format_t))
	If ($format_t[[$formatPosition_i]]="#")
		$format_t:=Change string($format_t; $md5_t[[$md5Position_i]]; $formatPosition_i)
		$md5Position_i:=$md5Position_i+1
	End if 
End for 

