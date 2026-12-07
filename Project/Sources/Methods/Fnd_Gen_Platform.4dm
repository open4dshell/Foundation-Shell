//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_Platform --> Number

// Returns the platform number.  
// Returns 10 if we're running on Mac OS X.
// Returns 3 if we're running on Windows.

// Access: Shared

// Parameters: None

// Returns: 
//   $platformNumber_i : Longint : The platform number

// Created by Dave Batton on Jul 24, 2003
// Mod by Wayne Stewart, (2019-10-30) - Removed dependence on IP Var
// <>Fnd_Gen_Platform_i
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE()->$platformNumber_i : Integer

Fnd_Gen_Init

If (Is Windows)
	$platformNumber_i:=3
Else 
	$platformNumber_i:=10
End if 

