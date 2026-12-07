//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_PositionR (find; string) --> Number

// Just like 4D's Position function, but work backwards.

// Access: Shared

// Parameters: 
//   $find_t : Text : The string to find
//   $inString_t : Text : The string to search in

// Returns: 
//   $posLast_i : Longint : The position of the first character

// Created by Dave Batton on Sep 16, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($find_t : Text; $inString_t : Text)->$posLast_i : Integer

var $posNext_i : Integer
var $string_t; $marker_t : Text

$string_t:=$inString_t

$marker_t:=Char(1)*Length($find_t)
If ($find_t=$marker_t)
	$marker_t:=Char(2)*Length($find_t)
End if 

$posLast_i:=0
Repeat 
	$posNext_i:=Position($find_t; $string_t)
	If ($posNext_i>0)
		$posLast_i:=$posNext_i
		$string_t:=Replace string($string_t; $find_t; $marker_t; 1)
	End if 
Until ($posNext_i=0)
