//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Cmpt","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Cmpt_SetLongintValue (variable name; longint value)

// Allows us to set a Longint variable without actually using the variable name
//   in this component.

// Access: Shared

// Parameters: 
//   $variableName_t : Text : The name of the variable
//   $longintValue_i : Longint : The value to set it to

// Returns: Nothing

// Created by Dave Batton on Feb 22, 2004
// Foundation 6 version by Wayne Stewart on 2021-03-26
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($variableName_t : Text; $longintValue_i : Integer)

Fnd_Cmpt_Init

Fnd.Cmpt.Longint:=$longintValue_i

EXECUTE FORMULA($variableName_t+":=Fnd.Cmpt.Longint")
