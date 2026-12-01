//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Cmpt","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Cmpt_GetBooleanValue (name of a Boolean variable) --> Boolean

// Returns the value of a Boolean variable (without actually using
//   the variable in this component).

// Access: Shared

// Parameters: 
//   $variableName_t : Text : The name of a Boolean variable

// Returns: 
//   $0 : Boolean : True if the Boolean is True

// Created by Dave Batton on Feb 22, 2004
// Foundation 6 version by Wayne Stewart on 2021-03-26

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($variableName_t : Text) : Boolean
//C_BOOLEAN($0)
//C_TEXT($1; $variableName_t)

$variableName_t:=$variableName_t

Fnd_Cmpt_Init

EXECUTE FORMULA("Fnd.Cmpt.Boolean:="+$variableName_t)

return Fnd.Cmpt.Boolean