//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_GetObject (name{; default{; scope}}) --> Object

// Retrieves an Object in from user's preferences file.  If an item 
//   with the specified name isn't found, the default value is returned (if specified).
//   Otherwise, an empty object is returned.

// The scope is a constant - Fnd_Pref_Local, Fnd_Pref_Server, Fnd_Pref_Shared -
//   or a label: any text, naming a namespace of the caller's own in
//   [Fnd_Pref]. A label is read from that namespace alone, so nothing local
//   shadows it; a constant only says where to store a default that has to be
//   created, and does not filter the read.

// Access: Shared

// Parameters: 
//   $itemName_t : Text : The name of the preference item
//   $inDefault_o : Object : Stored as the item when it is missing; Null reads without storing (optional)
//   $inItemScope_v : Variant : The scope or label if the default is used (optional)

// Returns: 
//   $prefObject_o : Longint : The saved value

// Created by Wayne Stewart, (2022-03-17)
// Modified by Wayne Stewart on 2023-07-27:
//   Remove the semaphore for read only access
//   Now calls the corresponding Fnd_Pref_SetObject routine to handle default value
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($itemName_t : Text; $inDefault_o : Object; $inItemScope_v : Variant)->$prefObject_o : Object

var $itemValue_o : Object
var $entry_o : Object
var $itemScope_v : Variant
var $oldErrorHandler_t : Text
var $parsedValue_o : Object

$itemValue_o:=New object
$itemScope_v:=Fnd_Pref_Local

If (Count parameters>=2)
	// OB Copy(Null) raises "Argument types are incompatible", so a Null default
	//   stays Null: the caller only wants to read.
	If ($inDefault_o#Null)
		$itemValue_o:=OB Copy($inDefault_o)  // We want to copy it to avoid accidental change later
	Else 
		$itemValue_o:=Null
	End if 
	If (Count parameters>=3)
		$itemScope_v:=$inItemScope_v
	End if 
End if 

Fnd_Pref_Init

If (Value type($itemScope_v)=Is text)
	
	// A label is a namespace, not a fallback, so the arrays and the shared
	//   owner are not consulted at all.
	If (Not(Fnd_Pref_GetSharedValue($itemName_t; ->$itemValue_o; String($itemScope_v))))
		
		If ((Count parameters>=2) && ($inDefault_o#Null))
			Fnd_Pref_SetObject($itemName_t; $itemValue_o; $itemScope_v)
		End if 
		
	End if 
	
Else 
	$entry_o:=Storage.Fnd.Pref.preferences[Lowercase($itemName_t)]
	
	Case of 
		: ($entry_o#Null)
			If (Num($entry_o.type)=Is object)
				// The cached text can be something JSON Parse rejects. Guard the parse
				//   alone; on failure, keep the caller's default rather than raising.
				$oldErrorHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				$parsedValue_o:=Null
				$parsedValue_o:=JSON Parse(String($entry_o.value))
				ON ERR CALL($oldErrorHandler_t)
				If ($parsedValue_o#Null)
					$itemValue_o:=$parsedValue_o
				End if 
			End if 
			
		: (Fnd_Pref_GetSharedValue($itemName_t; ->$itemValue_o))  // We found it in the shared prefs.
			
		: ((Count parameters>=2) && ($inDefault_o#Null))  // Only if they specified a real default value.
			// A Null default means "just read": storing it wrote an object entry with no
			//   value, which the next startup could not load.
			Fnd_Pref_SetObject($itemName_t; $itemValue_o; $itemScope_v)
			
	End case 
	
End if 


$prefObject_o:=$itemValue_o
