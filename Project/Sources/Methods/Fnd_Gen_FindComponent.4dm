//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_Gen_FindComponent (component name)

// Looks for a component's _Info method, in Foundation and then in the host, and adds the
//   component to Storage.Fnd.Gen.installedComponents or unavailableComponents.

// Fnd_Gen_ComponentAvailable calls this once per component, through Fnd_Gen_RunCooperative.

// Access: Private

// Parameters:
//   $component_t : Text : The name of the component

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
//   The body was the search in Fnd_Gen_ComponentAvailable, by Dave Batton.
// ----------------------------------------------------

#DECLARE($component_t : Text)

var $methodName_t; $errorMethod_t; $result_t : Text
var $oldErrorValue_i : Integer
var $available_b : Boolean

ARRAY TEXT($MethodNames_at; 0)
C_LONGINT(Error)

Fnd_Gen_Init  // May be running in its own process

// Maybe it's a Foundation sub-component?
// If it is, then it should have an info method
$methodName_t:=$component_t+"_Info"
METHOD GET NAMES($MethodNames_at; $methodName_t)  // No * => search Foundation code
$available_b:=(Size of array($MethodNames_at)>0)

If (Not($available_b))  // Check the host database
	METHOD GET NAMES($MethodNames_at; $methodName_t; *)  // With * => search Host code
	$available_b:=(Size of array($MethodNames_at)>0)
End if 

If (Not($available_b))  // Try this last version, realistically this code won't ever be called
	$oldErrorValue_i:=Error  // DB050130
	$errorMethod_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	Error:=0
	
	EXECUTE METHOD($methodName_t; $result_t; "name")
	$available_b:=(Error=0)  // The old way of doing it. It works again now
	
	// Restore the previous error value and error handler.
	ON ERR CALL($errorMethod_t)
	Error:=$oldErrorValue_i  // DB050130
	
End if 

If ($available_b)
	Use (Storage.Fnd.Gen.installedComponents)
		Storage.Fnd.Gen.installedComponents.push($component_t)
	End use 
Else 
	Use (Storage.Fnd.Gen.unavailableComponents)
		Storage.Fnd.Gen.unavailableComponents.push($component_t)
	End use 
End if 
