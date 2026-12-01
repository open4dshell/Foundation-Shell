//%attributes = {"shared":true,"preemptive":"incapable"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_Documentation

// Opens the Foundation Developer Reference (foundation.open4dshell.com/docs) in a web area.
//   It can be opened before Foundation is installed or running, and does not start it.

// Access: Shared

// Created by Wayne Stewart (9/6/2026)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $form_t; $processName_t : Text
var $form_o : Object
var $process_i; $window_i : Integer

$form_t:=Current method name
$processName_t:="$"+$form_t

If (Current process name=$processName_t)
	$form_o:=New object("webAreaURL"; "https://foundation.open4dshell.com/docs/")
	$form_o.foundationPresent:=Bool(Storage.Fnd.Shell.running)  // Only once Fnd_Shell_OnStartup has run: reading the docs must not start Foundation
	
	If ($form_o.foundationPresent)
		Fnd_Init
		Fnd_Gen_MenuBar  // Install the menu bar for this process, so Edit > Copy works in the web area.
	End if 
	
	$window_i:=Open form window($form_t; Plain form window; Horizontally centered; Vertically centered; *)
	SET WINDOW TITLE("Foundation Developer Reference")
	
	If ($form_o.foundationPresent)
		Fnd_Menu_Window_Add  // Add the window to the Window menu.
	End if 
	
	DIALOG($form_t; $form_o)
	
	If ($form_o.foundationPresent)
		Fnd_Menu_Window_Remove  // Remove it from the Window menu.
	End if 
	
	CLOSE WINDOW
	
Else 
	$process_i:=New process(Current method name; 0; $processName_t; *)  // One documentation window at a time
	RESUME PROCESS($process_i)
	SHOW PROCESS($process_i)
	BRING TO FRONT($process_i)
End if 
