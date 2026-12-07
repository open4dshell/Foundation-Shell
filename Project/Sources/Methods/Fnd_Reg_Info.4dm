//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_Info (label) --> Text

// Returns requested information.  See the Fnd_Gen_ComponentInfo method
//   for more information.

// Fnd_Reg licenses the host developer's application, not Foundation: it shows the
//   host's demo and registration dialogs and checks the unlock codes the host issues.

// Fnd_Reg needs a [Fnd_Reg] table in the host: ID Longint, Feature_Code Alpha 80,
//   Demo_Days Integer, Demo_Start_Date Date, Unlock_Code Alpha 40, User_Name
//   Alpha 80, License_Info Alpha 80 and Checksum Alpha 40. Fnd_Reg_Init offers
//   to create it with Fnd_Reg_CreateTable.

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired ("version" or "name")

// Returns: 
//   $reply_t : Text : Response

// Created by Dave Batton on Mar 6, 2005
// Modified by Gary Boudreaux on Dec 22, 2008
//   Enhanced parameter description in header info
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="name")
		$reply_t:="Foundation Registration"
		
	Else 
		$reply_t:="Fnd_LabelNotRecognized"
End case 

