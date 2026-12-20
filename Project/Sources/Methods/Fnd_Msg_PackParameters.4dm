//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Msg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Msg_PackParameters (msg; param 1 {... param N}) --> Text

// Adds the text parameters to the messasge using the same delimiter expected by
//   the Fnd_Msg_GetParameter routine.  This isn't rocket science, it's just
//   easier to maintain than creating the message string in multiple methods.

// Access: Shared

// Parameters: 
//   $1 : Text : The message to append parameter to
//   $2..$n : Text : The parameters to add to the message

// Returns: 
//   $0 : Text : The delimited paramters

// Created by Dave Batton on Nov 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// ==== BEGIN COMPILER DECLARATION BLOCK
// ---- 4D 20 R3 and later
#DECLARE($message_t : Text;  ...  : Text)->$packedMessage_t : Text
// ---- 4D 20 R2 and earlier
//C_TEXT($0; $1; ${2})
//var $message_t : Text
//$message_t:=$1
// ==== END COMPILER DECLARATION BLOCK
var $parameter_i : Integer

Fnd_Msg_Init

For ($parameter_i; 2; Count parameters)
	$message_t:=$message_t+Storage.Fnd.Msg.paramDelimiter+${$parameter_i}
End for 

return $message_t