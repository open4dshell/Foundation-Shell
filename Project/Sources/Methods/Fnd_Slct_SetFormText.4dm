//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_SetFormText ({$text1_t : Text {; $text2_t : Text}})

// Sets the two lines of text at the top of the next Select dialog: a heading and an
//   explanation. Whichever is not given (or is empty) is made up from the name of the
//   table being listed and the table the user is working in. With no parameter both
//   lines are cleared. Call it before Fnd_Slct_Record. Fnd_Slct_FormText does the same
//   and can also read the heading back.

// Access: Shared

// Parameters:
//   $text1_t : Text : The heading (optional)
//   $text2_t : Text : The explanation (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// Wayne Stewart (Claude), 2026-12-15 - Now a wrapper for Fnd_Slct_FormText
// ----------------------------------------------------

#DECLARE($text1_t : Text; $text2_t : Text)

var $current_t : Text

$current_t:=Fnd_Slct_FormText($text1_t; $text2_t)  // Always both, so a missing line is cleared
