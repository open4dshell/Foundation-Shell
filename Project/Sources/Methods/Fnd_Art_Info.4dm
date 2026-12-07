//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_Info (label) --> Text

// Returns requested information.  See the Fnd_Gen_ComponentInfo 
//   method for more information.

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired ("version" or "name")

// Returns: 
//   $reply_t : Text : Response

// Created by Dave Batton on Dec 27, 2004
// Modified by Gary Boudreaux on Dec 21, 2008
// Modified by Ed Heckman, October 27, 2015
//   Enhanced parameter description in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="name")
		$reply_t:="Foundation Art"
		
	Else 
		$reply_t:="Fnd_LabelNotRecognized"
End case 

