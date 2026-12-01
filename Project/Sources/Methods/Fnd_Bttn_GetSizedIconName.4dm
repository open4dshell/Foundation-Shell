//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_GetSizedIconName (icon name) -> Text

// Returns the name of the icon with the size embeded.

// Access: Private

// Parameters: 
//   $inIconName_t : Text : The icon name without the size

// Returns: 
//   $iconName_t : Text : The icon name with the size

// Created by Dave Batton on Jan 24, 2005
// Modified by Dave Batton on Apr 13, 2005
//   Added support for the Pref style toolbar button.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inIconName_t : Text)->$iconName_t : Text

$iconName_t:=$inIconName_t

Case of 
	: ($iconName_t#"Fnd_Bttn_@")
		// It's not one of our icons - don't mess with it.
	: (($iconName_t="Fnd_Bttn_16_@") | ($iconName_t="Fnd_Bttn_24_@") | ($iconName_t="Fnd_Bttn_32_@"))
		// It already has the size info - don't mess with it.
	: (Fnd.Bttn.style="Small@")
		$iconName_t:=Replace string($iconName_t; "Fnd_Bttn_"; "Fnd_Bttn_16_")
	: (Fnd.Bttn.platform="Win")  // For Large or Prefs
		$iconName_t:=Replace string($iconName_t; "Fnd_Bttn_"; "Fnd_Bttn_24_")
	: (Fnd.Bttn.platform="Mac")  // For Large or Prefs
		$iconName_t:=Replace string($iconName_t; "Fnd_Bttn_"; "Fnd_Bttn_32_")
	Else 
		Fnd_Gen_BugAlert(Current method name; "Unable to determine the button name.")
End case 
