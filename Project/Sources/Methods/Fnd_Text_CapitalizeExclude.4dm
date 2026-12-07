//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_CapitalizeExclude (->exclude array)

// Use this method to specify or determine the words that will not be
//   capitalized using the Fnd_Text_Capitalize method.
// To get a list of words that will be excluded from capitalization, pass an empty text array.
// To set the words to exclude from the capitalization routine, pass an
//   array with at least one element.
// To clear the list of words to exclude from the capitalization routines,
//   pass an array with one element consisting of a blank string.

// Access: Shared

// Parameters: 
//   $excludeWordsArray_ptr : Pointer : Text array of words to exclude

// Returns: Nothing

// Created by Dave Batton on May 12, 2004
// Modified by Dave Batton on Dec 29, 2005
//   Dereferenced the array pointer that wasn't previously getting dereferenced (dumb bug).
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($excludeWordsArray_ptr : Pointer)

var $excludeWord_t : Text
var $word_i : Integer

Fnd_Text_Init


If (Size of array($excludeWordsArray_ptr->)=0)  // DB051229 - Fixed a bug here.
	// Nothing passed, so hand the caller the list currently in force.
	ARRAY TEXT($excludeWordsArray_ptr->; 0)
	
	For each ($excludeWord_t; Storage.Fnd.Text.capExcludeWords)
		APPEND TO ARRAY($excludeWordsArray_ptr->; $excludeWord_t)
	End for each 
	
Else 
	Use (Storage.Fnd.Text)
		Storage.Fnd.Text.capExcludeWords:=New shared collection
		
		If ($excludeWordsArray_ptr->{1}#"")
			
			For ($word_i; 1; Size of array($excludeWordsArray_ptr->))
				Storage.Fnd.Text.capExcludeWords.push($excludeWordsArray_ptr->{$word_i})
			End for 
			
		End if 
	End use 
	
End if 
