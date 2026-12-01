//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_Reset

// Resets all of the available Foundation components.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 5, 2004
// Modified by : Vincent Tournier (5/7/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $errorMethod_t; $componentName_t; $code_t; $moduleName_t : Text
var $element_i : Integer
ARRAY TEXT($componentNames_at; 0)  //Modified by : Vincent Tournier (5/7/2011)

LIST TO ARRAY("Fnd_Gen_Components"; $componentNames_at)

// We're going to try to reset components, even if they're not installed.
//   So we'll ignore any errors.
$errorMethod_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")

// Now set the "initialized" process and interprocess variables to false for each component.
For ($element_i; Size of array($componentNames_at); 1; -1)
	$componentName_t:=$componentNames_at{$element_i}
	$code_t:=$componentName_t+"_Initialized_b:="+Command name(215)  // 215="False"
	EXECUTE FORMULA($code_t)  // Clear the "initialized" process variable.
	$code_t:="<>"+$code_t
	EXECUTE FORMULA($code_t)  // Now do the IP variable.
End for 

// A module that has moved off interprocess variables keeps its state in
//   Storage.Fnd.<module> and Fnd.<module>, neither of which the formulas above
//   can reach. Removing the object is the equivalent of clearing the old
//   Initialized flag: the module's Init rebuilds it on the next call.
For ($element_i; Size of array($componentNames_at); 1; -1)
	$moduleName_t:=Substring($componentNames_at{$element_i}; 5)  // "Fnd_Data" -> "Data"
	
	If (Storage.Fnd#Null)
		Use (Storage.Fnd)
			OB REMOVE(Storage.Fnd; $moduleName_t)
		End use 
	End if 
	
	If (Fnd#Null)
		OB REMOVE(Fnd; $moduleName_t)  // Per process, so no Use is needed.
		If ($moduleName_t="Out")
			OB REMOVE(Fnd; "out")  // Fnd_Out keeps its per-process state on Fnd.out, and object keys are case-sensitive.
		End if 
	End if 
	
End for 


// Restore the previous error handler.
ON ERR CALL($errorMethod_t)

// Pretend we didn't cause an error.
Error:=0
