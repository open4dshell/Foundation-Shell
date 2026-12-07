//%attributes = {"invisible":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_RunLoader (module)

// Runs a module's Load method (Fnd_Text_Load for "Text"), which does the part of its
//   setup that is needed once per session and is not thread-safe. Returns when the
//   Load method has finished.

// Call it from the module's Init method, only while the module's Initialized flag in
//   Storage is not True. The Load method must set that flag last. Never call this
//   inside a Use block: the Load method may need the same object.

// ```
//   If (Not(Bool(Storage.Fnd.Text.Initialized)))
//       Fnd_Gen_RunLoader("Text")
//   End if
// ```

// Access: Private

// Parameters:
//   $module_t : Text : The module, without its "Fnd_" prefix

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-07
// ----------------------------------------------------

#DECLARE($module_t : Text)

var $method_t; $processName_t : Text
var $processNumber_i; $giveUpTime_i : Integer

$method_t:="Fnd_"+$module_t+"_Load"

If (Fnd_Shell_IsPreemptive)
	$processName_t:="$"+$method_t
	Fnd_Shell_ExcludeFromQuit($processName_t)
	$processNumber_i:=New process($method_t; 0; $processName_t; *)  // * = one only, when several processes arrive together
	
	$giveUpTime_i:=Tickcount+(30*60)  // 30 seconds
	
	While ((Not(Bool(Storage.Fnd[$module_t].Initialized))) & (Tickcount<$giveUpTime_i))
		DELAY PROCESS(Current process; 1)
	End while 
	
	If (Not(Bool(Storage.Fnd[$module_t].Initialized)))
		LOG EVENT(Into system standard outputs; $method_t+" did not finish within 30 seconds.")  // Fnd_Gen_BugAlert is not thread-safe
	End if 
	
Else 
	// In this process, not a new one: Fnd_Shell_OnStartup reports what Fnd_Gen_Load
	//   leaves in this process's Fnd object. By name, so the compiler does not follow it.
	EXECUTE METHOD($method_t)
	
End if 
