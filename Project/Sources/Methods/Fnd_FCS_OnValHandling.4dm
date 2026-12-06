//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValHandling ($code_t : Text) --> Text

// Says how one method handles On Validate, ignoring comments. Pass a single method's code,
//   not a whole form's.
//   "none": it does not mention On Validate.
//   "hook": it calls Fnd_Hook_IO_OnValidate from its own On Validate handling, so under
//      MODIFY RECORD the hook runs twice (Foundation calls it too).
//   "own": it handles On Validate otherwise.

// Access: Private

// Parameters:
//   $code_t : Text : The method's code

// Returns:
//   $handling_t : Text : "none", "own" or "hook"

// Created by Wayne Stewart (Claude) (2026-11-27)
// Wayne Stewart (Claude), 2026-12-07 - JSON Validate no longer counts as On Validate
// ----------------------------------------------------

#DECLARE($code_t : Text)->$handling_t : Text

var $stripped_t : Text
var $extract_o : Object

$handling_t:="none"

// Most code never mentions On Validate; only that code is worth reading character by character
If (Position("On Validate"; $code_t)>0)
	$stripped_t:=Fnd_IO_StripComments($code_t)

	If (Match regex("(?i)\\bOn Validate\\b"; $stripped_t; 1))  // Whole words, or JSON Validate would match
		$handling_t:="own"

		If (Position("Fnd_Hook_IO_OnValidate"; $stripped_t)>0)
			// A clean Case branch tells whether the call is in it; any other shape is taken as calling it there
			$extract_o:=Fnd_FCS_OnValExtract($code_t)
			If ((Not($extract_o.recognised)) || ($extract_o.hookCalls>0))
				$handling_t:="hook"
			End if
		End if
	End if
End if
