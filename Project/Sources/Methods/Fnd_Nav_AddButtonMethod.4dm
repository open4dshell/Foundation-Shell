//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_AddButtonMethod (method; label{; foreground color; background color})

// Adds a new button to the palette and assigns the method as its action.
// If a button already exists with that label, it is updated.

// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters:
//   $methodName_t : Text : The method name to execute
//   $label_t : Text : The button label
//   $inForegroundColor_i : Longint : The text color (optional)
//   $inBackgroundColor_i : Longint : The background color (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 11, 2003
// Modified by Dave Batton on Jul 1, 2004
//   This method can now be called to update the palette while it's displayed.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($methodName_t : Text; $label_t : Text; $inForegroundColor_i : Integer; $inBackgroundColor_i : Integer)

var $settings_o : Object


Fnd_Nav_Init

$settings_o:=New object("methodName"; $methodName_t)

If (Count parameters>=3)
	$settings_o.foregroundColor:=$inForegroundColor_i
	$settings_o.backgroundColor:=$inBackgroundColor_i
End if 

Fnd_Nav_Add($label_t; $settings_o)
