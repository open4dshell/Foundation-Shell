//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Test_IsRunning --> Boolean

// True while a Fnd_Test run is open (Storage.test exists and is not closed).

// Access: Private

// Parameters: None

// Returns:
//   $running_b : Boolean : True while a test run is open

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE()->$running_b : Boolean

$running_b:=(Storage.test#Null) && (Not(Bool(Storage.test.closed)))
