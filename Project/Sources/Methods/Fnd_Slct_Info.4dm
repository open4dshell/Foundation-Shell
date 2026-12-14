//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Info ($request_t : Text) --> $reply_t : Text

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

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Fnd_Slct_Init

Case of
	: ($request_t="version")
		$reply_t:="6.0"

	: ($request_t="name")
		$reply_t:="Foundation Select"

	Else
		$reply_t:="Fnd_LabelNotRecognized"
End case
