//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: BugAlert (routine name{; details})

// Allows an older Foundation based database to use the new Fnd_Gen_BugAlert routine.
// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $methodName_t : Text : The calling method name
//   $optionalDetails_t : Text : More information about the problem (optional)

// Returns: Nothing

// Created by Dave Batton on Feb 22, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($methodName_t : Text; $optionalDetails_t : Text)

Fnd_Cmpt_Init

$methodName_t:=$methodName_t
$methodName_t:=Replace string($methodName_t; " method"; "")
$methodName_t:=Replace string($methodName_t; " object method"; "")
$methodName_t:=Replace string($methodName_t; " form method"; "")
$methodName_t:=Replace string($methodName_t; " trigger"; "")

If (Count parameters>=2)
	Fnd_Gen_BugAlert($methodName_t; $optionalDetails_t)
Else 
	Fnd_Gen_BugAlert($methodName_t)
End if 
