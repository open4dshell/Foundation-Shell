//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}

// ----------------------------------------------------
// Project Method: Fnd_Gen_IsRunning --> Boolean

// True when Foundation is loaded as a component inside a host, rather than
//   being open as a project in its own right.

// Access: Shared

// Parameters: None

// Returns:
//   $isRunning_b : Boolean : True when running inside a host

// Created by Vincent Tournier (2011-12-08)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE()->$isRunning_b : Boolean

$isRunning_b:=Fnd_Gen_RunningInHost
