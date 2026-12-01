//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_ComponentAvailable (component name) --> Boolean

// Returns true if the component is installed.
// "Foundation" is accepted as another name for "Fnd", Foundation as a whole.

// Access: Shared

// Parameters:
//   $component_t : Text : The name of the component

// Returns:
//   $available_b : Boolean : True if the component is available

// Created by Dave Batton on Jul 28, 2003
// Modified by Dave Batton on Jan 30, 2005
//  This routine no longer changes the value of 4D's Error variable.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($component_t : Text)->$available_b : Boolean

Fnd_Gen_Init


var $methodName_t; $errorMethod_t; $formula_t; $result_t : Text
var $oldErrorValue_i : Integer


ARRAY TEXT($Components_at; 0)
ARRAY TEXT($MethodNames_at; 0)

C_LONGINT(Error)

$available_b:=False

If ($component_t="Foundation")  // The name a host developer sees; the method is Fnd_Info
	$component_t:="Fnd"
End if 

Case of 
	: (Storage.Fnd.Gen.installedComponents.indexOf($component_t)>=0)
		$available_b:=True
		
	: (Storage.Fnd.Gen.unavailableComponents.indexOf($component_t)>=0)
		$available_b:=False
		
		
	Else 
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
			
			$formula_t:=$component_t+"_Info"
			
			EXECUTE METHOD($formula_t; $result_t; "name")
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
End case 

