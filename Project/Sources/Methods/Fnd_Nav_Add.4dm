//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_Add (label{; settings}) --> Number

// Adds a button with the specified label to Storage.Fnd.Nav.buttons.
// If a button with that label already exists, no new button is added.
// The settings object's properties (methodName, tableNumber, foregroundColor,
//   backgroundColor) are written onto the new or found button, all inside the
//   one Use, so the palette never sees a half-set button.
// Returns the number of the new or found button.

// Access: Private

// Parameters: 
//   $label_t : Text : The new button's label
//   $settings_o : Object : Button properties to set (optional)

// Returns: 
//   $element_i : Longint : The new button's number

// Created by Dave Batton on Jul 1, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($label_t : Text; $settings_o : Object)->$element_i : Integer

var $button_o : Object
var $key_t : Text
var $indices_c : Collection


Use (Storage.Fnd.Nav)
	$indices_c:=Storage.Fnd.Nav.buttons.indices("label = :1"; $label_t)
	
	If ($indices_c.length=0)
		Storage.Fnd.Nav.buttons.push(New shared object("label"; $label_t; "tableNumber"; 0; "methodName"; ""; "foregroundColor"; Foreground color; "backgroundColor"; Background color))
		$element_i:=Storage.Fnd.Nav.buttons.length
	Else 
		$element_i:=$indices_c[0]+1  // Button numbers are 1-based, as the form objects are.
	End if 
	
	$button_o:=Storage.Fnd.Nav.buttons[$element_i-1]
	$button_o.label:=$label_t
	If ($settings_o#Null)
		For each ($key_t; $settings_o)
			$button_o[$key_t]:=$settings_o[$key_t]
		End for each 
	End if 
	
	Storage.Fnd.Nav.needsRedraw:=True
End use 

If (Process number(String(Storage.Fnd.Nav.ProcessName))>0)  // The palette is open: tell it to redraw.
	POST OUTSIDE CALL(Process number(String(Storage.Fnd.Nav.ProcessName)))
End if 
