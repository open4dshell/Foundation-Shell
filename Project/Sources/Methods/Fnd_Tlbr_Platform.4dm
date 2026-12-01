//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Platform ({platform name}) --> Text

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
//   $0 : Text : The selected platform

// Created by Dave Batton on Jan 16, 2005
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($requestedPlatform_t : Text) : Text

Fnd_Tlbr_Init

If (Count parameters>=1)
	$requestedPlatform_t:=$requestedPlatform_t
	
	Case of 
		: ($requestedPlatform_t="Auto")
			If (Is Windows)
				Fnd.Tlbr.Platform_t:="Win"
			Else 
				Fnd.Tlbr.Platform_t:="Mac"
			End if 
		: ($requestedPlatform_t="Mac")
			Fnd.Tlbr.Platform_t:=$requestedPlatform_t
		: ($requestedPlatform_t="Win")
			Fnd.Tlbr.Platform_t:=$requestedPlatform_t
		Else 
			Fnd_Gen_BugAlert(Current method name; "Invalid platform: "+$requestedPlatform_t)
	End case 
	
	Fnd_Tlbr_SetVariables
	
	Fnd.Tlbr.BackgroundIsValid_b:=False  // Force the toolbar background to redraw.
End if 

return Fnd.Tlbr.Platform_t
