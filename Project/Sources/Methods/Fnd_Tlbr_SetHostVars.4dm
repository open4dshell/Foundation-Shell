//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_SetHostVars (->pointer array {; ->pointer array {; ->text}})

// Called by the first toolbar button method of the Fnd_Tlbr_Toolbar form to
//   pass the host's button picture variables to the component. Only the first
//   parameter is used.

// Access: Shared

// Parameters: 
//   $hostPictureVariables_ptr : Pointer : Host picture variables
//   $hostPictureButtons_ptr : Pointer : Not used (optional)
//   $hostInfoVariables_ptr : Pointer : Not used (optional)

// Returns: Nothing

// Created by Dave Batton on Oct 8, 2007
// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter description in header
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($hostPictureVariables_ptr : Pointer; $hostPictureButtons_ptr : Pointer; $hostInfoVariables_ptr : Pointer)

var $i : Integer
var $element_ptr : Pointer

Fnd_Tlbr_Init

Fnd.Tlbr.HostPictureVars_c:=New collection
For ($i; 1; Size of array($hostPictureVariables_ptr->))
	$element_ptr:=$hostPictureVariables_ptr->{$i}
	If (Is nil pointer($element_ptr))
		Fnd.Tlbr.HostPictureVars_c.push(Null)  // A nil pointer is held as Null.
	Else 
		Fnd.Tlbr.HostPictureVars_c.push($element_ptr)
	End if 
End for 

