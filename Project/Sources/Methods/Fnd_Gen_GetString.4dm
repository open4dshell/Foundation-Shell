//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_GetString (component; internal string{; replace1..replace5})

// Calls the Foundation localization routines if they're available.
//   If not, the default English string is returned.

// Access: Shared

// Parameters: 
//   $moduleName_t : Text : The component's code ("Fnd_xxx")
//   $internalLabel_t : Text : The lookup code
//   $inReplacementString1_t..$inReplacementString3_t : Text : Replacement strings (optional)

// Returns: 
//   $localisedString_t : Text : The localized string

// Created by Dave Batton on Dec 30, 2003
// Modified by Dave Batton on May 30, 2004
//   Now handles the same optional parameters handled by Fnd_Loc_GetString.
// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter description in header to reflect actual maximum number of optional parameters
//   NOTE: Even though 6 parameters are defined, only 5 are handled by the code
// 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable call 
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($moduleName_t : Text; $internalLabel_t : Text; $inReplacementString1_t : Text; $inReplacementString2_t : Text; $inReplacementString3_t : Text)->$localisedString_t : Text

var $localizedString_t; $replacementString_t : Text
var $moduleElement_i; $labelElement_i : Integer

// Currently the parameters part isn't implemented.

Fnd_Gen_Trace


$localizedString_t:=Fnd_Loc_GetString($moduleName_t; $internalLabel_t)

/* This is a large chu
If (Fnd_Gen_ComponentAvailable("Fnd_Loc"))  // Calls Fnd_Gen_Init.
EXECUTE METHOD("Fnd_Loc_GetString"; $localizedString_t; $moduleName_t; $internalLabel_t)

Else 
If (Not(Semaphore(<>Fnd_Gen_LocSemaphore_t; 300)))  // Wait up to 5 seconds.
$moduleElement_i:=Find in array(<>Fnd_Gen_LocModules_at; $moduleName_t)
If ($moduleElement_i=-1)
Fnd_Gen_BugAlert(Current method name; "Attempted to get a localized string from a component that hasn't been localized.")
End if 

If ($moduleElement_i>0)
$labelElement_i:=Find in array(<>Fnd_Gen_LocLookupCodes_at{$moduleElement_i}; $internalLabel_t)
If ($labelElement_i>0)
$localizedString_t:=<>Fnd_Gen_LocStrings_at{$moduleElement_i}{$labelElement_i}
Else 
Fnd_Gen_BugAlert(Current method name; "Unable to find the \""+$moduleName_t+"_EN:"+$internalLabel_t+"\" string for localization.")
End if 

Else 
Fnd_Gen_BugAlert(Current method name; "Unable to load the \""+$moduleName_t+"_EN\" strings for localization.")
End if 

CLEAR SEMAPHORE(<>Fnd_Gen_LocSemaphore_t)
End if 
End if 

*/
// Replace any <<n>> style placeholders with the extra parameters.
For ($labelElement_i; 1; Count parameters-2)
	Case of 
		: ($labelElement_i=1)  // An ugly work-around for a bug in 4D v11 SQL.
			$replacementString_t:=$inReplacementString1_t
		: ($labelElement_i=2)
			$replacementString_t:=$inReplacementString2_t
		: ($labelElement_i=3)
			$replacementString_t:=$inReplacementString3_t
		: ($labelElement_i=4)
			$replacementString_t:=$localisedString_t
	End case 
	$localizedString_t:=Replace string($localizedString_t; "<<"+String($labelElement_i)+">>"; $replacementString_t)
End for 

$localisedString_t:=$localizedString_t