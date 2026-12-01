//%attributes = {"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: __BuildComponent

// Builds the component for the running 4D. The version is read from
//   CFBundleShortVersionString in Resources/InfoPlist.json and the target from
//   Application version. See Release/README.md.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// __BuildComponent
// Created by Wayne Stewart (25/11/2026)
//  Method is an autostart type
//     waynestewart@mac.com
// ----------------------------------------------------

var $ProcessID_i; $StackSize_i; $WindowID_i : Integer
var $Form_t; $DesiredProcessName_t : Text

// ----------------------------------------------------

$StackSize_i:=0
$Form_t:=""
$DesiredProcessName_t:=Current method name

If (Current process name=$DesiredProcessName_t)
	var $status : Object
	
	$status:=Fnd_FCS_BuildComponent
	If ($status.success)
		SHOW ON DISK($status.path)
		Alert2("Successful Build")
		
	End if 
	
	
Else 
	// This version allows for any number of processes
	// $ProcessID_i:=New Process(Current method name;$StackSize_i;$DesiredProcessName_t)
	
	// On the other hand, this version allows for one unique process
	$ProcessID_i:=New process(Current method name; $StackSize_i; $DesiredProcessName_t; *)
	
	RESUME PROCESS($ProcessID_i)
	SHOW PROCESS($ProcessID_i)
	BRING TO FRONT($ProcessID_i)
End if 

