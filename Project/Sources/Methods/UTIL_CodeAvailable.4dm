//%attributes = {"invisible":true,"shared":true}
// ----------------------------------------------------
// Project Method: UTIL_CodeAvailable (code) --> Boolean

// Returns true if the component is installed.

// Access: Shared

// Parameters:
//   $code_t : Text : The name of a component or method

// Returns:
//   $available_b : Boolean : True if the component or method is available

// Created by Wayne Stewart on 2026-08-19
// ----------------------------------------------------


#DECLARE($code_t : Text)->$available_b : Boolean

var $i; $max_i : Integer

ARRAY TEXT($Components_at; 0)
ARRAY TEXT($MethodNames_at; 0)

$available_b:=False
COMPONENT LIST($Components_at)

If (Find in array($Components_at; $code_t)>=1)
	$available_b:=True
	
Else   // No component with that name check methods
	
	METHOD GET PATHS(Path project method; $MethodNames_at)
	
	If (Find in array($MethodNames_at; $code_t)>=1)
		$available_b:=True
	End if 
	
End if 

