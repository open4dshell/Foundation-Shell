//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_SetFormText ({$text1_t : Text {; $text2_t : Text}})

// Sets the two lines of text at the top of the Select dialog: a heading and an
//   explanation. Whichever is not given (or is empty) is made up from the name of the
//   table being listed and the table the user is working in. Call it before
//   Fnd_Slct_Record; the setting lasts for the process.

// Access: Shared

// Parameters:
//   $text1_t : Text : The heading (optional)
//   $text2_t : Text : The explanation (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($text1_t : Text; $text2_t : Text)

var $numberOfParameters_i : Integer

Fnd_Slct_Init

$numberOfParameters_i:=Count parameters

Fnd.Slct.text1:=""
Fnd.Slct.text2:=""

If ($numberOfParameters_i>=1)
	Fnd.Slct.text1:=$text1_t
End if
If ($numberOfParameters_i>=2)
	Fnd.Slct.text2:=$text2_t
End if
