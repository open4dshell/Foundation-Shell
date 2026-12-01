//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Gen_LaunchAsNewProcess (method name; process name) --> Boolean


// Launches the specified process as a new process.  If the process is already

//   running, it's just brought to the front.


// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared


// Parameters: 

//   $methodName_t : Text : The method name to launch

//   $newProcessName_t : Text : The name to give the new process


// Returns:

//   $go_b : Boolean : True if we're in a new process


// Created by Dave Batton on Nov 19, 2003

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($methodName_t : Text; $newProcessName_t : Text)->$go_b : Boolean

var $currentProcessName_t : Text
var $processNumber_i : Integer


Fnd_Gen_Init

$currentProcessName_t:=Current process name

Case of 
	: (($currentProcessName_t=$newProcessName_t) & (Not(Fnd.Gen.ProcessLaunched_b)))
		$go_b:=True
		Fnd.Gen.ProcessLaunched_b:=True
		
	: (Process number($newProcessName_t)>0)
		BRING TO FRONT(Process number($newProcessName_t))
		$go_b:=False
		
	: ($newProcessName_t#$currentProcessName_t)  // This is not in its own process
		
		Fnd.Gen.ProcessLaunched_b:=False
		$processNumber_i:=New process($methodName_t; Fnd_Gen_DefaultStackSize; $newProcessName_t)
		$go_b:=False
		
	Else 
		TRACE
End case 
