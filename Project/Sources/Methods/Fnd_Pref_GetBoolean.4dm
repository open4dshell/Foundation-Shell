//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_GetBoolean (name{; default{; scope}}) --> Boolean

// Retrieves a Boolean value in from user's preferences file.  If an item with the
//   specified name isn't found, the default value is returned (if specified).
//   Otherwise False is returned.

// The scope is a constant - Fnd_Pref_Local, Fnd_Pref_Server, Fnd_Pref_Shared -
//   or a label: any text, naming a namespace of the caller's own in
//   [Fnd_Pref]. A label is read from that namespace alone, so nothing local
//   shadows it; a constant only says where to store a default that has to be
//   created, and does not filter the read.

// Access: Shared

// Parameters: 
//   $itemName_t : Text : The name of the preference item
//   $inItemValue_b : Boolean : The default value (optional)
//   $inItemScope_v : Variant : The scope or label if the default is used (optional)

// Returns: 
//   $itemValue_b : Boolean : The saved value

// Created by Dave Batton on Sep 16, 2003
// Modified by Dave Batton on Mar 23, 2006
//   Changed the semaphore timeout to a variable.
//   Now displays a BugAlert if the semaphore times-out.
//   Added the scope parameter.
// Modified by Wayne Stewart on 2023-07-27:
//   Remove the semaphore for read only access
//   Now calls the corresponding Fnd_Pref_SetBoolean routine to handle default value
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($itemName_t : Text; $inItemValue_b : Boolean; $inItemScope_v : Variant)->$itemValue_b : Boolean

var $itemValue_t : Text
var $entry_o : Object
var $itemScope_v : Variant

$itemValue_b:=False
$itemScope_v:=Fnd_Pref_Local


If (Count parameters>=2)
	$itemValue_b:=$inItemValue_b
	If (Count parameters>=3)
		$itemScope_v:=$inItemScope_v
	End if 
End if 
Fnd_Pref_Init

If (Value type($itemScope_v)=Is text)
	
	// A label is a namespace, not a fallback, so the arrays and the shared
	//   owner are not consulted at all.
	If (Not(Fnd_Pref_GetSharedValue($itemName_t; ->$itemValue_b; String($itemScope_v))))
		
		If (Count parameters>=2)
			Fnd_Pref_SetBoolean($itemName_t; $itemValue_b; $itemScope_v)
		End if 
		
	End if 
	
Else 
	$entry_o:=Storage.Fnd.Pref.preferences[Lowercase($itemName_t)]
	
	Case of 
		: ($entry_o#Null)
			If (Num($entry_o.type)=Is boolean)
				$itemValue_b:=(String($entry_o.value)="true")
			End if 
			
		: (Fnd_Pref_GetSharedValue($itemName_t; ->$itemValue_b))  // We found it in the shared prefs.
			
		: (Count parameters>=2)  // Only if they specified a default value.
			Fnd_Pref_SetBoolean($itemName_t; $itemValue_b; $itemScope_v)
			
	End case 
	
End if 

