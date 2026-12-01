//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_AddItem (command name; method name)

// Adds a command to the Command Dialog.

// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: 
//   $commandName_t : Text : The command name to add to the dialog
//   $commandMethod_t : Text : The method name to run if it's selected

// Returns: Nothing

// Created by Dave Batton on Sep 30, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($commandName_t : Text; $commandMethod_t : Text)

var $element_i : Integer


Fnd_List_Init

$element_i:=Fnd.List.Commands.indexOf($commandName_t)  // 0-based, -1 if it is not there yet

If ($element_i=-1)
	Fnd.List.Commands.push($commandName_t)
	Fnd.List.Methods.push($commandMethod_t)
Else 
	Fnd.List.Methods[$element_i]:=$commandMethod_t
End if 
