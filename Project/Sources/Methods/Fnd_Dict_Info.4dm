//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_Info (label) --> Text

// Returns requested information. See the Fnd_Gen_ComponentInfo 
//   method for more information.

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired ("version" or "name")

// Returns: 
//   $reply_t : Text : Response

// Created by Dave Batton on Sep 23, 2007
// Modified by Gary Boudreaux on Dec 22, 2008
//   Enhanced parameter description in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="name")
		$reply_t:="Foundation Dictionary"
		
	Else 
		$reply_t:="Fnd_LabelNotRecognized"
End case 

