//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_IsPreemptive --> Boolean

// Returns True if the current process is running preemptively.

// Always False in interpreted mode, and in any process whose method is not
// thread-safe.

// Access: Shared

// Parameters: None

// Returns:
//   $isPreemptive_b : Boolean : True if the current process is preemptive

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE()->$isPreemptive_b : Boolean

var $me_c : Collection

// Command 1495 is "Get process activity" on 20 and "Process activity" from
//   20 R10. Fnd_Shell_CommandWrapper resolves the name the same way, but its
//   error path reaches the log and Fnd_Gen_Init, which call this method.
$me_c:=Formula from string(Command name(1495)).call().processes.query("number = :1"; Current process)
$isPreemptive_b:=($me_c.length>0) && $me_c[0].preemptive
