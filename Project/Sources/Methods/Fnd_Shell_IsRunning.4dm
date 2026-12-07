//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_IsRunning --> Boolean

// Returns True if the shell is running.

// Access: Shared

// Parameters: None

// Returns: 
//   $isShellRunning_b : Boolean : Is the shell running?

// Created by Dave Batton on Sep 29, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE()->$isShellRunning_b : Boolean

Fnd_Shell_Init

$isShellRunning_b:=Bool(Storage.Fnd.Shell.running)