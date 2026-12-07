//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_Info ($request_t : Text) --> $reply_t : Text

// Returns requested information. See the Fnd_Gen_ComponentInfo method
//   for more information.

// Responds to:
//  • version - what version.
//  • name - the name of the module.

// Access: Shared

// Parameters:
//   $request_t : Text : Info desired

// Returns:
//   $reply_t : Text : Response

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Fnd_Incl_Init

Case of
	: ($request_t="version")
		$reply_t:="6.0"

	: ($request_t="name")
		$reply_t:="Foundation Included Lists"

	Else
		$reply_t:="Fnd_LabelNotRecognized"
End case
