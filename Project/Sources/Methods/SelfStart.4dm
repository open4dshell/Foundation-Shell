//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: SelfStart (method name; process name)

// Converts a call to Foundation 3's SelfStart routine to the new
//   Fnd_Gen_LaunchAsNewProcess routine.

// Access: Shared

// Parameters: 
//   $methodName_t : Text : The name of the calling method
//   $processName_t : Text : The process name

// Returns: 
//   $isNewProcess_b : Boolean : True if we're in a new process

// Created by Dave Batton on Mar 10, 2004
// Modified by Gary Boudreaux on Dec 21, 2008
//   Corrected parameter list in header

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($methodName_t : Text; $processName_t : Text)->$isNewProcess_b : Boolean

$isNewProcess_b:=Fnd_Gen_LaunchAsNewProcess($methodName_t; $processName_t)