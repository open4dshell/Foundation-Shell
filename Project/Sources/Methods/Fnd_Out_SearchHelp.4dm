//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchHelp ({maximum length}) --> Text

// The names of the fields the list's search box looks in, joined by commas:
//   all of them for its help tip, or, given a maximum length, as many as fit
//   followed by an ellipsis, for its placeholder. A single name is never
//   shortened.
// A host can call it from Fnd_Hook_Out_SearchFields, after the
//   Fnd_Out_AddSearchField lines, to include the list in a tooltip it gives to
//   Fnd_Out_SearchHint.

// Access: Shared

// Parameters:
//   $maxLength_i : Integer : The longest text wanted (optional; default every name)

// Returns:
//   $help_t : Text : The searched fields' names

// Created by Wayne Stewart (Claude) on 2026-11-04
// ----------------------------------------------------

#DECLARE($maxLength_i : Integer)->$help_t : Text

var $titles_c : Collection
var $i : Integer

Fnd_Out_Init

$titles_c:=Fnd.out.searchFields.extract("title")
$help_t:=$titles_c.join(", ")

If (($maxLength_i>0) && (Length($help_t)>$maxLength_i) && ($titles_c.length>1))
	$help_t:=$titles_c[0]
	$i:=1
	// Every name together is too long, so this stops before it runs out of names
	While (Length($help_t+", "+$titles_c[$i])<$maxLength_i)
		$help_t:=$help_t+", "+$titles_c[$i]
		$i:=$i+1
	End while
	$help_t:=$help_t+"…"
End if
