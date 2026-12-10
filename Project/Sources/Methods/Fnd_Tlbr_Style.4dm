//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Style ({style name}) --> Text

// Sets and gets the toolbar style name.
// Can be (use the constants rather than the strings):
//   Fnd_Tlbr_StyleLarge ("Large")
//   Fnd_Tlbr_StylePrefs ("Prefs")
//   Fnd_Tlbr_StyleSmall1 ("Small1")
//   Fnd_Tlbr_StyleSmall2 ("Small2")

// Access: Shared

// Parameters: 
//   $requestedStyle_t : Text : The style to use (optional)

// Returns: 
//   $0 : Text : The selected style

// Created by Dave Batton on Jan 16, 2005
// Modified by Dave Batton on Apr 13, 2005
//   Supports the new Prefs toolbar style.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($requestedStyle_t : Text) : Text

Fnd_Tlbr_Init

If (Count parameters>=1)
	Case of 
		: ($requestedStyle_t="Large")
			Fnd.Tlbr.Style_t:=$requestedStyle_t
			
		: ($requestedStyle_t="Prefs")
			Fnd.Tlbr.Style_t:=$requestedStyle_t
			
		: ($requestedStyle_t="Small1")
			Fnd.Tlbr.Style_t:=$requestedStyle_t
			
		: ($requestedStyle_t="Small2")
			Fnd.Tlbr.Style_t:=$requestedStyle_t
			
		Else 
			Fnd_Gen_BugAlert(Current method name; "Invalid style name: "+$requestedStyle_t)
	End case 
	
	Fnd_Tlbr_SetVariables
	Fnd.Tlbr.BackgroundIsValid_b:=False
End if 

return Fnd.Tlbr.Style_t
