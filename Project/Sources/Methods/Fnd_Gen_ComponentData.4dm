//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_ComponentData (->prefixes array{; ->installed versions array{; ->current versions array}})

// Modifies the arrays to contain the installed Foundation
//   component prefixes, installed versions, and current versions.

// Access: Shared

// Parameters: 
//   $namesArray_ptr : Pointer : A text array to receive the component prefixes
//   $versionsArray_ptr : Pointer : A text array to receive the installed component version numbers (optional)
//   $crntVersionsArray_ptr : Pointer : A text array to receive the current component version numbers (optional)

// Returns: Nothing

// Created by Dave Batton on Jan 13, 2004
// Modified by Dave Batton on Feb 5, 2004
//   This method now returns Foundation components that aren't installed if version
//   information is requested.
// Modified by Dave Batton on Dec 12, 2004
//   Now tries to use each component's _Info method if it exists.
// Modified by Dave Batton on Jan 30, 2005
//   Now also returns an array of the latest know version numbers.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Thread-safe
// ----------------------------------------------------

#DECLARE($namesArray_ptr : Pointer; $versionsArray_ptr : Pointer; $crntVersionsArray_ptr : Pointer)

var $componentName_t : Text
var $getInstalledVersions_b; $geCrntVersions_b; $available_b : Boolean
var $element_i : Integer

If (Count parameters>=2)
	$getInstalledVersions_b:=True
	If (Count parameters>=3)
		$geCrntVersions_b:=True
	Else 
		$geCrntVersions_b:=False
	End if 
Else 
	$getInstalledVersions_b:=False
End if 

Fnd_Gen_ListToArray("Fnd_Gen_Components"; $namesArray_ptr)

For ($element_i; Size of array($namesArray_ptr->); 1; -1)
	$componentName_t:=$namesArray_ptr->{$element_i}
	$available_b:=Fnd_Gen_ComponentAvailable($componentName_t)
	Case of 
		: ($getInstalledVersions_b)  // We want to do this even if it's not available.
			INSERT IN ARRAY($versionsArray_ptr->; 1)
			$versionsArray_ptr->{1}:=Fnd_Gen_ComponentInfo($componentName_t; "Version")
			Case of 
				: ($versionsArray_ptr->{1}="Component Not Available")  // It failed the _Init test.
					$versionsArray_ptr->{1}:=""
				: ($versionsArray_ptr->{1}="Component Did Not Respond")  // It may not have an _Info method (yet).
					$versionsArray_ptr->{1}:=Fnd_Gen_GetDatabaseInfo($componentName_t+"Version")
			End case 
		: (Not($available_b))
			DELETE FROM ARRAY($namesArray_ptr->; $element_i)
	End case 
End for 

If ($geCrntVersions_b)
	Fnd_Gen_ListToArray("Fnd_Gen_ComponentVersions"; $crntVersionsArray_ptr)
End if 