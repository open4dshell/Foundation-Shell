//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_Info (label) --> Text

// Returns requested information from the Fnd_FCS module.

// Access: Shared

// Parameters: 
//   $1 : Text : Info desired ("version", "devSync", "name", "dependencies", or "manifest")

// Returns: 
//   $0 : Text : Response

// Created by Wayne Stewart, 2026-07-08
//  Based on the Foundation component info methods
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="devSync")
		$reply_t:="70"
		
	: ($request_t="min4DVersion")
		$reply_t:="2000"  // 20 LTS is the minimum version of 4D
		
	: ($request_t="name")
		$reply_t:="Fnd_FCS"
		
	: ($request_t="dependencies")
		$reply_t:="Util"  // comma-separated module folder names this module requires
		
	: ($request_t="manifest")
		$reply_t:=Fnd_FCS_Manifest
		
	Else 
		$reply_t:="Label Not Recognised"
End case 

$0:=$reply_t