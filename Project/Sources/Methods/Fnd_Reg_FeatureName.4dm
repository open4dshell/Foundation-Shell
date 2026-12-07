//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_FeatureName ({feature code{; feature name}}) --> Text

// Sets and gets the feature name for the specified feature code.
// This name is used in the registration dialogs.
// These names can be localized, so they're not stored in the with the registration
//   information. If you want to use something other than the default values, you'll
//   need to call this method to set up the names before trying to retrieve them or
//   before displaying the registration dialogs.
// The Application code returns the database name.
// Other feature codes return "Feature: codename"

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : The feature code (optional)
//   $inFeatureName_t : Text : The new feature name (optional)

// Returns: 
//   $featureName_t : Text : The current feature name

// Created by Dave Batton on Jan 2, 2006
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text; $inFeatureName_t : Text)->$featureName_t : Text

var $entry_o : Object

Fnd_Reg_Init

$entry_o:=Fnd_Reg_FeatureEntry((Count parameters>=1) ? $inFeatureCode_t : "")
If (Count parameters>=2)
	Use ($entry_o)
		$entry_o.name:=$inFeatureName_t
	End use 
End if 

$featureName_t:=String($entry_o.name)
