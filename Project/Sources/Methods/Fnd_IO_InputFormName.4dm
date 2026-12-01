//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_InputFormName ({form name}) --> Text

// Allows the developer to get and set the name of the input form to use.

// Access: Shared

// Parameters: 
//   $inFormName_t : Text : The new input form name (optional)

// Returns: 
//   $inputFormName_t : Text : The input form name

// Created by Dave Batton on Aug 20, 2003
// Modified by Dave Batton on May 30, 2004
//   Now this method also returns the input form name.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inFormName_t : Text)->$inputFormName_t : Text

Fnd_IO_Init

If (Count parameters>=1)
	Fnd.IO.InputFormName_t:=$inFormName_t
End if 

$inputFormName_t:=Fnd.IO.InputFormName_t
