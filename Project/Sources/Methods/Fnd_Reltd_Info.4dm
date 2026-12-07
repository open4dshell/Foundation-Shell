//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reltd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reltd_Info (label) --> Text

// Returns requested information.  See the Fnd_Gen_ComponentInfo 
//   method for more information.

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired

// Returns: 
//   $reply_t : Text : Response

// Created by Wayne Stewart (2023-02-27)
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="name")
		$reply_t:="Fnd_Reltd"
		
	Else 
		$reply_t:="Fnd_LabelNotRecognized"
		
End case 

