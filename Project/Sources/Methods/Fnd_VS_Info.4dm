//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_Info (label) --> Text

// Returns requested information.  See the Fnd_Gen_ComponentInfo 
//   method for more information.

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired ("version" or "name")

// Returns: 
//   $reply_t : Text : Response

// Created by Dave Batton on Dec 27, 2004
// Modified by Dave Batton on Feb 23, 2005
//   Updated the version number to 4.1.
// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter description in header
// WBS 01 DEC 2024: Swap to Var and Declare
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="name")
		$reply_t:="Foundation Virtual Structure"
		
	Else 
		$reply_t:="Fnd_LabelNotRecognized"
End case 

