//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_FormText ({$text1_t : Text {; $text2_t : Text}}) --> $currentText1_t : Text

// Sets, and returns, the two lines of text at the top of the next Select dialog: a
//   heading and an explanation. Whichever is not given (or is empty) is made up from
//   the name of the table being listed and the table the user is working in. Giving the
//   heading alone clears the explanation. With no parameter it changes nothing and
//   returns the heading now set. Call it before Fnd_Slct_Record, which forgets both
//   lines when the dialog closes.

// Access: Shared

// Parameters:
//   $text1_t : Text : The heading (optional)
//   $text2_t : Text : The explanation (optional)

// Returns:
//   $currentText1_t : Text : The heading now set; empty if the dialog will make one up

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($text1_t : Text; $text2_t : Text)->$currentText1_t : Text

var $numberOfParameters_i : Integer

Fnd_Slct_Init

$numberOfParameters_i:=Count parameters

If ($numberOfParameters_i>=1)
	Fnd.Slct.text1:=$text1_t
	Fnd.Slct.text2:=""
	If ($numberOfParameters_i>=2)
		Fnd.Slct.text2:=$text2_t
	End if
End if

$currentText1_t:=Fnd.Slct.text1
