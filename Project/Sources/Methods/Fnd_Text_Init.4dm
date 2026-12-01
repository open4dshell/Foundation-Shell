//%attributes = {"invisible":true,"folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_Init

// Initializes the state used by the text routines. Every Fnd_Text method calls
//   it, so it runs often and is safe to repeat.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Apr 27, 2004
// Modified by Dave Batton on Dec 27, 2004
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $language_t; $listName_t : Text
var $word_i : Integer

ARRAY TEXT($words_at; 0)
ARRAY LONGINT($listRefs_ai; 0)
ARRAY TEXT($listNames_at; 0)

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Text=Null) || (Not(Bool(Storage.Fnd.Text.Initialized))))
	
	// Foundation ships an EN list only, so a host running in any other language
	//   falls back to English rather than asking for a list that is not there.
	$language_t:=Fnd_Gen_ComponentInfo("Fnd_Loc"; "language")
	$listName_t:="Fnd_Text_CapExclude_EN"
	
	If (Length($language_t)=2)
		LIST OF CHOICE LISTS($listRefs_ai; $listNames_at)
		
		If (Count in array($listNames_at; "Fnd_Text_CapExclude_"+$language_t)>0)
			$listName_t:="Fnd_Text_CapExclude_"+$language_t
			
		End if 
		
	End if 
	
	// Read outside the lock, so only the assembly below holds it.
	LIST TO ARRAY($listName_t; $words_at)
	
	Use (Storage.Fnd)
		
		// Re-tested inside the lock, because the test above is not one.
		If ((Storage.Fnd.Text=Null) || (Not(Bool(Storage.Fnd.Text.Initialized))))
			
			// ISO-8859-1 is what the hand written digest hashed — one byte per
			//   character — so it stays the default. Fnd_Text_MD5Encoding
			//   changes it for a host that wants UTF-8.
			// ISO-8859-1 is one byte per character, which is what the hand
			//   written digest hashed, so stored digests still match.
			Storage.Fnd.Text:=New shared object("md5Encoding"; "ISO-8859-1")
			
			Use (Storage.Fnd.Text)
				Storage.Fnd.Text.capExcludeWords:=New shared collection
				
				For ($word_i; 1; Size of array($words_at))
					Storage.Fnd.Text.capExcludeWords.push(" "+$words_at{$word_i}+" ")
					
				End for 
				
				// Written last, so a reader testing it sees a complete object.
				Storage.Fnd.Text.Initialized:=True
			End use 
			
		End if 
		
	End use 
	
End if 
