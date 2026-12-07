//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_DemoMessage ({feature code{; message}}) --> Text

// Sets and gets the demo message for the specified feature code.
// This text is displayed in the demo dialog.
// This text can be localized, so it's not stored in the with the registration
//   record. If you want to use something other than the default values, you'll
//   need to call this method to set up the names before trying to retrieve them or
//   before displaying the registration dialogs.
// Pass an empty string to revert to the default message (from the localization strings).

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : The feature code (optional)
//   $inMessage_t : Text : The new demo message (optional)

// Returns: 
//   $demoMessage_t : Text : The current demo message

// Created by Dave Batton on Jan 2, 2006
// Modified by Gary Boudreaux on Dec 22, 2008
//   Modified header info to reflect optional aspect of $1
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text; $inMessage_t : Text)->$demoMessage_t : Text

var $entry_o : Object

Fnd_Reg_Init

$entry_o:=Fnd_Reg_FeatureEntry((Count parameters>=1) ? $inFeatureCode_t : "")
If (Count parameters>=2)
	Use ($entry_o)
		$entry_o.demoMessage:=$inMessage_t
	End use 
End if 

$demoMessage_t:=String($entry_o.demoMessage)
