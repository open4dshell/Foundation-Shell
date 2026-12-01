//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_ListToArray (list name; ->array)

// A wrapper for 4D's LIST TO ARRAY command.  Tries to read in a
//   list with an asterisk appended to the name first.  If all it gets is
//   an empty list (which probably indicates no list) then it tries to
//   read in a list without the asterisk.
// A host without a Fnd_Host_ListToArray method gets an empty array and one
//   bug report per session naming the missing method.
// See also the Fnd_Loc_Editor_ArrayToList method.

// Access: Private

// Parameters: 
//   $listName_t : Text : The list name
//   $array_ptr : Pointer : The text array

// Returns: Nothing

// Created by Dave Batton on Jun 13, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

//ARRAY TEXT($localizations_at;0)  ` $array_ptr is a 2D array, so we can't pass it directly.
//
//  ` Try a listname with an asterisk first.
//EXECUTE METHOD("Fnd_Host_ListToArray";*;$listName_t+"*";->$localizations_at)
//
//  ` If it comes back empty, try a the list without the asterisk.
//If (Size of array($localizations_at)=0)
//EXECUTE METHOD("Fnd_Host_ListToArray";*;$listName_t;->$localizations_at)
//End if 
//
//COPY ARRAY($localizations_at;$array_ptr->)

#DECLARE($listName_t : Text; $array_ptr : Pointer)

var $report_b : Boolean

If (Fnd_Shell_DoesMethodExist("Fnd_Host_ListToArray")=0)
	
	// EXECUTE METHOD raises nothing for a missing method, so without this the
	//   array just comes back empty. Reported once per session, not per list.
	Use (Storage.Fnd)
		$report_b:=Not(Bool(Storage.Fnd.LocHookMissing))
		Storage.Fnd.LocHookMissing:=True
	End use 
	
	If ($report_b)
		Fnd_Gen_BugAlert2(Current method name; "The host database has no Fnd_Host_ListToArray method, so no localized strings can be loaded. The host must implement Fnd_Host_ListToArray.")
	End if 
	
Else 
	// Try a listname with an asterisk first.
	EXECUTE METHOD("Fnd_Host_ListToArray"; *; $listName_t+"*"; $array_ptr)
	
	// If it comes back empty, try a the list without the asterisk.
	If (Size of array($array_ptr->)=0)
		EXECUTE METHOD("Fnd_Host_ListToArray"; *; $listName_t; $array_ptr)
	End if 
	
End if 
