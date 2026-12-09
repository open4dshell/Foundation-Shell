//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_StatusMessage ({new text}) --> Text

// Allows for the getting and setting of the information text line displayed
//   in the standard toolbar output form.

// Access: Shared

// Parameters: 
//   $newStatus_t : Text : The text to set for the info line (optional)

// Returns: 
//   $0 : Text : The text that's displayed in the info line.

// Created by Dave Batton on Feb 21, 2004
// Modified by Dave Batton on Feb 27, 2007
//   The status text object is now hidden if it contains no text.
// Modified 9/10/09 to fix passing pointers to host variables in compiled apps
//[1] Added by: John Craig (8/17/09)
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-09 - Shows and hides the tint of the modern toolbar form
// ----------------------------------------------------

#DECLARE($newStatus_t : Text) : Text

var $statusbarObjectName_t : Text
var $visible_b : Boolean

Fnd_Tlbr_Init

If (Count parameters>=1)
	Fnd.Tlbr.Status_t:=$newStatus_t
	
	// Acts on the toolbar form in the current context; whatever variable the host bound the object to is set.
	OBJECT SET VALUE("Fnd_Tlbr_StatusText"; $newStatus_t)
	
	$visible_b:=($newStatus_t#"")
	
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_StatusText"; $visible_b)
	$statusbarObjectName_t:="Fnd_Tlbr_Info_"+Fnd.Tlbr.Platform_t
	OBJECT SET VISIBLE(*; $statusbarObjectName_t; $visible_b)
	Fnd_Tlbr_TintUpdate
End if 

return Fnd.Tlbr.Status_t
