//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Object_GetNumber (object name) --> Number

// Returns the object number (array element number) for
//   the specified object name.

// Access: Private

// Parameters: 
//   $objectName_t : Text : A toolbar object name

// Returns: 
//   $objectNumber_i : Longint : The array element number

// Created by Mark Mitchenall on 20/4/02
//   Oribinally named toolbar_Item_GetID.
//Toolbar Component - © mitchenall.com 2002

// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($objectName_t : Text)->$objectNumber_i : Integer

$objectNumber_i:=0

If (Fnd.Tlbr.Names_c.length=0)
	//No toolbars defined, return an error  
	
	$objectNumber_i:=-1
Else 
	$objectNumber_i:=(Fnd.Tlbr.Names_c.indexOf($objectName_t)+1)  // 1-based, as the object names; 0 when not found
End if 
