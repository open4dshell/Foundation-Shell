//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_Info (label) --> Text

// Returns requested information.  See the Fnd_Gen_ComponentInfo
//   method for more information.

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired ("version" or "name")

// Returns: 
//   $reply_t : Text : Response

// Created by Dave Batton on May 12, 2004
// Modified by Dave Batton on Dec 28, 2004
//   Updated the version number to 4.0.5.
// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter description in header
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="name")
		$reply_t:="Foundation Text"
		
	Else 
		$reply_t:="Fnd_LabelNotRecognized"
End case 

$reply_t:=$reply_t


// 1686773510