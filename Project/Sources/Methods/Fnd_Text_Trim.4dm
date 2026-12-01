//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_Trim (text) --> Text

// Strips native Trim whitespace from both ends of text: space, tab, LF, CR,
//   vertical tab and form feed. Non-breaking space is deliberately excluded.

// Access: Shared

// Parameters:
//   $inTheText_t : Text : The text to trim

// Returns:
//   $theText_t : Text : The trimmed text

// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($inTheText_t : Text)->$theText_t : Text

$theText_t:=Fnd_Text_StripSpaces($inTheText_t; 3; " "+Char(Tab)+Char(Line feed)+Char(Carriage return)+Char(11)+Char(12))
