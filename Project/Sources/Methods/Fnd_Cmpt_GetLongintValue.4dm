//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Cmpt","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Cmpt_GetLongintValue (name of an integer variable) --> Longint

// Returns the value of a long integer (without actually using
//   the variable in this component).

// Access: Shared

// Parameters: 
//   $variableName_t : Text : The name of a Longint variable

// Returns: 
//   $longintValue_i : Longint : Returns the value of the longint

// Created by Dave Batton on Feb 22, 2004
// Foundation 6 version by Wayne Stewart on 2021-03-26
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($variableName_t : Text)->$longintValue_i : Integer

Fnd_Cmpt_Init

EXECUTE FORMULA("Fnd.Cmpt.Longint:="+$variableName_t)

$longintValue_i:=Fnd.Cmpt.Longint