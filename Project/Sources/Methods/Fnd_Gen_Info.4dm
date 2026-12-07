//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_Info (label) --> Text

// Returns requested information.  See the Fnd_Gen_ComponentInfo 
//   method for more information.

// Responds to:
//   version: The current version of the component
//   name: The name of the component
//   minimum_extras_version: The minimum version number of Foundation Extras to compare to the Fnd_Gen_ExtrasVersion constant
//   minimum_extras_version_string: The minimum version number of Foundation Extras as a string
//   compiled: Whether the component itself is running compiled, as the text "True" or "False" (not "1"/"0") — evaluated inside the component, so a host can tell its own compiled state from Foundation's

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired

// Returns: 
//   $reply_t : Text : Response

// Created by Dave Batton on Dec 27, 2004
// Modified by Dave Batton on Feb 7, 2006
//   Added the new "minimum_extras_version" option.
//   This routine no longer calls Fnd_Pref_Init.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="name")
		$reply_t:="Foundation General"
		
	: ($request_t="language")
		$reply_t:=Fnd_Loc_LanguageCode
		
	: ($request_t="minimum_extras_version")  // See Fnd_Gen_PlugInAvailable.
		$reply_t:="0420"
		
	: ($request_t="minimum_extras_version_string")  // Used by Fnd_Gen_Init.
		$reply_t:="4.2"
		
	: ($request_t="compiled")
		$reply_t:=(Is compiled mode) ? "True" : "False"
		
	Else 
		$reply_t:="Fnd_LabelNotRecognized"
End case 

