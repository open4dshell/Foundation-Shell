//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_GetWindow (name; ->left; ->top; ->right; ->bottom)

// Retrieves a text value in from user's preferences file.  If an item with the
//   specified name isn't found, the default value is returned (if specified).

// Access: Shared

// Parameters: 
//   $prefName_t : Text : The name of the preference item
//   $left_ptr : Pointer : The left coordinate
//   $top_ptr : Pointer : The top coordinate
//   $right_ptr : Pointer : The right coordinate
//   $bottom_ptr : Pointer : The bottom coordinate

// Returns: Nothing

// Created by Dave Batton on Sep 16, 2003
// Modified by Dave Batton on Mar 23, 2006
//   Changed the semaphore timeout to a variable.
//   Now displays a BugAlert if the semaphore times-out.
// Modified by Wayne Stewart on 2023-07-27:
//   Remove the semaphore for read only access
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($prefName_t : Text; $left_ptr : Pointer; $top_ptr : Pointer; $right_ptr : Pointer; $bottom_ptr : Pointer)

var $prefValue_t : Text
var $entry_o : Object
var $coordinates_c : Collection


Fnd_Pref_Init

$entry_o:=Storage.Fnd.Pref.preferences[Lowercase($prefName_t)]

If ($entry_o#Null)
	If (Num($entry_o.type)=-1)
		$prefValue_t:=String($entry_o.value)
		
		$coordinates_c:=Split string($prefValue_t; ", ")
		
		// Four parts is the test, not the sign of them. The old guard wanted one
		//   coordinate above zero, which refused every window on a screen left of
		//   or above the main one - coordinates that were valid when they were
		//   saved. What it was really guarding against was an unparsable value,
		//   and the part count says that directly.
		If ($coordinates_c.length=4)
			$left_ptr->:=Num($coordinates_c[0])
			$top_ptr->:=Num($coordinates_c[1])
			$right_ptr->:=Num($coordinates_c[2])
			$bottom_ptr->:=Num($coordinates_c[3])
		End if 
	End if 
End if 

