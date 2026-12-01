//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValIndent ($line_t : Text) --> Text

// Returns the tabs and spaces a line of code starts with.

// Access: Private

// Parameters:
//   $line_t : Text : One line of code

// Returns:
//   $indent_t : Text : Its leading tabs and spaces, or ""

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($line_t : Text)->$indent_t : Text

var $i : Integer

$i:=1
// Character codes, not text: 4D's = treats control characters as nothing
While (($i<=Length($line_t)) && ((Character code($line_t[[$i]])=Tab) || (Character code($line_t[[$i]])=Space)))
	$i:=$i+1
End while

$indent_t:=Substring($line_t; 1; $i-1)
