//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_StripSpaces (text{; options{; altSpaces}}) --> Text

// Strips spaces from the text that is passed to it.
// If no second parameter is passed, leading and trailing spaces
//    are stripped from the text.
// Add these values together to specify which spaces to strip:
//    1 + 2 = 3 to strip leading and trailing spaces
//    1 + 4 = 5 to strip leading and double spaces
//    etc.
// A third optional parameter allows you to specify alternatives or multiples:
//    " " - normal behaviour
//    char(9) - strip tabs
//    " "+char(9) - strip spaces and tabs
//    " "+char(9)+char(160) - and non-breaking spaces
// Leading and trailing runs may mix the characters in any order.
// Matching is strict, so a character is stripped only if it is listed.. 

// Access: Shared

// Parameters: 
//   $inTheText_t : Text : The text from which to strip spaces
//   $inOptions_i : Longint : Options (optional)
//      1 = Remove leading spaces
//      2 = Remove trailing spaces 
//      4 = Remove double spaces within the text 
//   $inAltSpaces_t : Text : Alternatives to spaces (optional)

// Returns: 
//   $theText_t : Text : The text with spaces stripped

// Created by Dave Batton on Apr 26, 2004
// Modified by Gary Boudreaux on Dec 21, 2008
//   Corrected spelling in description of return value in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inTheText_t : Text; $inOptions_i : Integer; $inAltSpaces_t : Text)->$theText_t : Text

$theText_t:=$inTheText_t
If (Length($theText_t)>0)  // No point in proceeding if it's a blank string
	
	var $options_i; $numberOfParameters_i; $currentCharacter_i; $numberOfCharacters_i : Integer
	var $alternativeSpaces_t; $theCharacter_t; $twoCharacters_t : Text
	
	$numberOfParameters_i:=Count parameters
	$options_i:=Choose(($numberOfParameters_i>=2); $inOptions_i; 3)
	$alternativeSpaces_t:=Choose(($numberOfParameters_i>=3); $inAltSpaces_t; " ")
	
	$numberOfCharacters_i:=Length($alternativeSpaces_t)
	
	// Leading and trailing are tested against the whole set at once, so a run
	//   that mixes them - tab, space, non-breaking space, tab - comes off in a
	//   single pass. Comparison is strict (*): the collation treats a
	//   non-breaking space as an ordinary one, so without it the default " "
	//   would strip characters the caller never asked for.
	If (($options_i & 1)#0)  // Get rid of leading "spaces".
		While (($theText_t#"") && (Position(Substring($theText_t; 1; 1); $alternativeSpaces_t; *)>0))
			$theText_t:=Substring($theText_t; 2)
		End while 
	End if 
	
	If (($options_i & 2)#0)  // Get rid of trailing "spaces".
		While (($theText_t#"") && (Position(Substring($theText_t; Length($theText_t); 1); $alternativeSpaces_t; *)>0))
			$theText_t:=Substring($theText_t; 1; Length($theText_t)-1)
		End while 
	End if 
	
	If (($options_i & 4)#0)  // Get rid of double "spaces" in the text.
		
		// A double is a pair of the same character, so this one is per character.
		For ($currentCharacter_i; 1; $numberOfCharacters_i)
			$theCharacter_t:=$alternativeSpaces_t[[$currentCharacter_i]]
			$twoCharacters_t:=$theCharacter_t+$theCharacter_t
			
			While (Position($twoCharacters_t; $theText_t; *)>0)
				$theText_t:=Replace string($theText_t; $twoCharacters_t; $theCharacter_t; *)
			End while 
			
		End for 
		
	End if 
	
	
End if   // The string is not blank.
