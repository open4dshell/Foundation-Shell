//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_ProcessName ($processNumber_i : Integer) --> Text

// Returns the name of a process, or an empty string if there is no such
// process. An empty result is the test for "has it gone".

// Process info would answer this in one line but only from 20 R10, so the
// answer comes from Process activity, which every supported version has.

// Process number 0 is not addressable: 4D gives it to its own preemptive
// processes, several at once. Asking for it returns an empty string.

// Access: Shared

// Parameters:
//   $processNumber_i : Integer : The process number to look up

// Returns:
//   $processName_t : Text : The process name, or "" if it is not running

// Created by Wayne Stewart (Claude) on 2026-08-10
// ----------------------------------------------------

#DECLARE($processNumber_i : Integer)->$processName_t : Text

var $activity_o : Object
var $matches_c : Collection

$processName_t:=""

If ($processNumber_i>0)
	$activity_o:=Fnd_Shell_CommandWrapper("Process activity")
	$matches_c:=$activity_o.processes.query("number = :1"; $processNumber_i)
	
	If ($matches_c.length>0)
		$processName_t:=$matches_c[0].name
	End if 
	
End if 
