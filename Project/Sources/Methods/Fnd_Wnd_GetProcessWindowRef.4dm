//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_GetProcessWindowRef (process number) --> Number

// Returns the window ref for the frontmost window of the specified process.

// Access: Private

// Parameters: 
//   $processNumber_i : Longint : A process number

// Returns: 
//   $0 : Longint : A window reference or 0

// Created by Dave Batton on Mar 20, 2004
// WBS 30 NOV 2024: Swap to Var and Declare
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($processNumber_i : Integer) : Integer

var $windowRef_i; $foundRef_i : Integer

$foundRef_i:=0

$windowRef_i:=Frontmost window

Repeat 
	If (Window process($windowRef_i)=$processNumber_i)
		$foundRef_i:=$windowRef_i
	End if 
	$windowRef_i:=Next window($windowRef_i)
Until (($windowRef_i=0) | ($foundRef_i#0))

return $foundRef_i
