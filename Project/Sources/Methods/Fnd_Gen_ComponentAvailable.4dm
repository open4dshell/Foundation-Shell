//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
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
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------


#DECLARE($component_t : Text)->$available_b : Boolean

Fnd_Gen_Init

If ($component_t="Foundation")  // The name a host developer sees; the method is Fnd_Info
	$component_t:="Fnd"
End if 

If ((Storage.Fnd.Gen.installedComponents.indexOf($component_t)<0) & (Storage.Fnd.Gen.unavailableComponents.indexOf($component_t)<0))
	Fnd_Gen_RunCooperative("Fnd_Gen_FindComponent"; $component_t)  // Not asked about before
End if 

$available_b:=(Storage.Fnd.Gen.installedComponents.indexOf($component_t)>=0)
