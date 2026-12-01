//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_PopupParens ($text_t : Text) --> Text

// Wraps text in ornamental parentheses (U+2768 / U+2769) for a popup item; a plain "(" at the start of an item disables it.

// Access: Private

// Parameters:
//   $text_t : Text : The text to wrap

// Returns:
//   $0 : Text : The wrapped text

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($text_t : Text)->$wrapped_t : Text

$wrapped_t:=Char(0x2768)+$text_t+Char(0x2769)
