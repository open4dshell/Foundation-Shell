//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_Info (label) --> Text

// Returns requested information.  See the Fnd_Gen_ComponentInfo 
//   method for more information.

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired ("version" or "name" or "position" or "title")

// Returns: 
//   $reply_t : Text : Response

// Created by Dave Batton on Dec 27, 2004
// Modified by Dave Batton on Jan 15, 2005
//   Added an option to get the window position and title variable values.
// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter description in header
// WBS 4 November 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="name")
		$reply_t:="Foundation Windows"
		
	: ($request_t="position")  // DB050115
		Fnd_Wnd_Init
		$reply_t:=String(Fnd.Wnd.WindowPosition_i)
		
	: ($request_t="title")  // DB050115
		Fnd_Wnd_Init
		$reply_t:=Fnd.Wnd.WindowTitle_t
		
	Else 
		$reply_t:="Fnd_LabelNotRecognized"
End case 

