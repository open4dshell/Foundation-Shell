//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_TypeName (type) --> Text

// The stored type of a preference, as something to read. Preferences keep the
//   4D type constant they were written with, and a window rectangle is stored
//   as Is Window Coordinates rather than as a type of its own.

// ```
//   Fnd_Pref_TypeName(Is text)  -->  "Text"
//   Fnd_Pref_TypeName(Is Window Coordinates)       -->  "Window"
// ```

// Access: Private

// Parameters:
//   $type_i : Integer : The type the preference was stored with

// Returns:
//   $typeName_t : Text : The name to show

// Created by Wayne Stewart (Claude) on 2026-08-15
// ----------------------------------------------------

#DECLARE($type_i : Integer)->$typeName_t : Text

Case of 
		
		// Fnd_Pref_SetWindow stores four coordinates as one comma separated
		//   string under this marker, which is not one of 4D's type constants.
	: ($type_i=Is Window Coordinates)
		$typeName_t:="Window"
		
	: ($type_i=Is text)
		$typeName_t:="Text"
		
	: ($type_i=Is longint)
		$typeName_t:="Integer"
		
	: ($type_i=Is real)
		$typeName_t:="Real"
		
	: ($type_i=Is boolean)
		$typeName_t:="Boolean"
		
	: ($type_i=Is object)
		$typeName_t:="Object"
		
	Else 
		$typeName_t:="Type "+String($type_i)
		
End case 
