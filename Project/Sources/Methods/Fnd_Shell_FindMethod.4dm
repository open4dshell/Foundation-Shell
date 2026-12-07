//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_Shell_FindMethod (method name)

// Looks for a method in the host, and keeps the answer in Storage.Fnd.Shell.hostMethods,
//   keyed by the lowercased name. Fnd_Shell_DoesMethodExist runs this for a preemptive
//   process, through Fnd_Gen_RunCooperative.

// Access: Private

// Parameters:
//   $methodName_t : Text : The name of the method

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

#DECLARE($methodName_t : Text)

ARRAY TEXT($names_at; 0)

Fnd_Shell_InitStorage  // May be running in its own process

METHOD GET NAMES($names_at; $methodName_t; *)  // * means get the host methods

Use (Storage.Fnd.Shell.hostMethods)
	Storage.Fnd.Shell.hostMethods[Lowercase($methodName_t)]:=Num(Size of array($names_at)>0)
End use 
