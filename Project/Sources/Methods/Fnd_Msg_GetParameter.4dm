//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Msg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Msg_GetParameter (parameters string; num) --> Text

// Gets parameters out of the message.  Also see Fnd_Msg_PackParameters.

// Access: Shared

// Parameters: 
//   $inParameterList_t : Text : A string full of parameters
//   $inParameterList_t : Number : The parameter number to get

// Returns: 
//   $parameterValue_t : Text : The parameter value

// Created by Dave Batton on Nov 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inParameterList_t : Text; $parameterNumber_i : Integer)->$parameterValue_t : Text

var $parameterList_t : Text
var $position_i; $parameter_i : Integer

$parameterList_t:=$inParameterList_t

Fnd_Msg_Init

$parameterValue_t:=""

// We need to add an extra delimiter to the end of the parameter list to make this
//   work.
$parameterList_t:=$parameterList_t+Storage.Fnd.Msg.paramDelimiter

For ($parameter_i; 1; $parameterNumber_i)
	$position_i:=Position(Storage.Fnd.Msg.paramDelimiter; $parameterList_t)
	If ($position_i>0)
		$parameterValue_t:=Substring($parameterList_t; 1; $position_i-1)
		$parameterList_t:=Substring($parameterList_t; $position_i+Length(Storage.Fnd.Msg.paramDelimiter))
	End if 
End for 
