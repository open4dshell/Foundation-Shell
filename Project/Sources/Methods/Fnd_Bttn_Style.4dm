//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_Style ({Style name}) --> Text

// Sets and gets the toolbar style name.
// Can be:
//   "Large"
//   "Prefs"
//   "Small1"
//   "Small2"

// Access: Shared

// Parameters: 
//   $requestedStyle_t : Text : The style to use (optional)

// Returns: 
//   $selectedStyle_t : Text : The selected style

// Created by Dave Batton on Jan 16, 2005
// Modified by Dave Batton on Apr 13, 2005
//   Added support for the new "Prefs" button style.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($requestedStyle_t : Text)->$selectedStyle_t : Text

Fnd_Bttn_Init

If (Count parameters>=1)
	
	Case of 
		: ($requestedStyle_t="Large")
			Fnd.Bttn.style:=$requestedStyle_t
		: ($requestedStyle_t="Prefs")
			Fnd.Bttn.style:=$requestedStyle_t
		: ($requestedStyle_t="Small1")
			Fnd.Bttn.style:=$requestedStyle_t
		: ($requestedStyle_t="Small2")
			Fnd.Bttn.style:=$requestedStyle_t
		Else 
			Fnd_Gen_BugAlert(Current method name; "Invalid style: "+$requestedStyle_t)
	End case 
	
	Fnd_Bttn_SetVariables
End if 

$selectedStyle_t:=Fnd.Bttn.style
