//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_Platform ({platform name}) --> Text

// Sets and gets the toolbar platform name.
// Can be:
//   "Win"
//   "Mac"
//   "Auto"
// Only "Mac" or "Win" will be returned.

// Access: Shared

// Parameters: 
//   $requestedPlatform_t : Text : The platform to use (optional)

// Returns: 
//   $selectedPlatform_t : Text : The selected platform

// Created by Dave Batton on Jan 16, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($requestedPlatform_t : Text)->$selectedPlatform_t : Text

Fnd_Bttn_Init

If (Count parameters>=1)
	
	Case of 
		: ($requestedPlatform_t="Auto")
			If (Is Windows)
				Fnd.Bttn.platform:="Win"
			Else 
				Fnd.Bttn.platform:="Mac"
			End if 
		: ($requestedPlatform_t="Mac")
			Fnd.Bttn.platform:=$requestedPlatform_t
		: ($requestedPlatform_t="Win")
			Fnd.Bttn.platform:=$requestedPlatform_t
		Else 
			Fnd_Gen_BugAlert(Current method name; "Invalid platform: "+$requestedPlatform_t)
	End case 
	
	Fnd_Bttn_SetVariables
End if 

$selectedPlatform_t:=Fnd.Bttn.platform
