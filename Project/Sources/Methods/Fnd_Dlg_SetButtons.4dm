//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_SetButtons ({button 1{; button 2{; button 3}}})

// Sets the button texts for the upcoming alerts.

// Access: Shared

// Parameters: 
//   $inButton1_t : Text : The OK button text or "" or "*" for localized "OK" (optional)
//   $inButton2_t : Text : The Cancel button text or "*" for localized "Cancel" (optional)
//   $inButton3_t : Text : The third button text (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 4, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inButton1_t : Text; $inButton2_t : Text; $inButton3_t : Text)

var $numberOfParameters_i : Integer

Fnd_Dlg_Init

$numberOfParameters_i:=Count parameters

If ($numberOfParameters_i>=1)
	Fnd.Dlg.Button1_t:=$inButton1_t
	
	If ($numberOfParameters_i>=2)
		Fnd.Dlg.Button2_t:=$inButton2_t
		
		If ($numberOfParameters_i>=3)
			Fnd.Dlg.Button3_t:=$inButton3_t
		Else 
			Fnd.Dlg.Button3_t:=""
		End if 
		
	Else 
		Fnd.Dlg.Button2_t:=""
	End if 
	
Else 
	Fnd.Dlg.Button1_t:="*"
End if 