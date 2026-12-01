//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_PasswordEntry (->srcArea; ->curValue) --> Boolean

// Replaces typed characters with bullet characters for password entry.
// Returns True if the value has changed.
// Based on the Keystroke function example in the 4D documentation.

// Access: Private

// Parameters: 
//   $formObject_ptr : Pointer : A pointer to the form object
//   $currentValue_ptr : Pointer : A pointer to a text variable that holds the contents

// Returns: 
//   $valueChanged_b : Boolean : True if the current value has changed

// Created by Dave Batton on Jul 25, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($formObject_ptr : Pointer; $currentValue_ptr : Pointer)->$valueChanged_b : Boolean

var $newValue_t : Text
var $start_i; $end_i : Integer


// Get the text selection range within the enterable area
GET HIGHLIGHT($formObject_ptr->; $start_i; $end_i)
// Start working with the current value
$newValue_t:=$currentValue_ptr->
// Depending on the key pressed or the character entered,
// Perform the appropriate actions
Case of 
		
		// The Backspace (Delete) key has been pressed    
	: (Character code(Keystroke)=Backspace)
		// Delete the selected characters or the character at the left of the text cursor 
		$newValue_t:=Substring($newValue_t; 1; $start_i-1-Num($start_i=$end_i))+Substring($newValue_t; $end_i)
		
		// An acceptable character has been entered
		//: (Position(Keystroke;"abcdefghjiklmnopqrstuvwxyz -0123456789")>0)
		// Allow any printable character.
	: ((Character code(Keystroke)>=SP ASCII code) & (Character code(Keystroke)<DEL ASCII code))
		If ($start_i#$end_i)
			// One or several characters are selected, the keystroke is going to override them
			$newValue_t:=Substring($newValue_t; 1; $start_i-1)+Keystroke+Substring($newValue_t; $end_i)
		Else 
			// The text selection is the text cursor
			Case of 
					// The text cursor is currently at the begining of the text          
				: ($start_i<=1)
					// Insert the character at the begining of the text          
					$newValue_t:=Keystroke+$newValue_t
					// The text cursor is currently at the end of the text
				: ($start_i>=Length($newValue_t))
					// Append the character at the end of the text          
					$newValue_t:=$newValue_t+Keystroke
				Else 
					// The text cursor is somewhere in the text, insert the new character
					$newValue_t:=Substring($newValue_t; 1; $start_i-1)+Keystroke+Substring($newValue_t; $start_i)
			End case 
		End if 
		
		If (Is Windows)
			FILTER KEYSTROKE("*")
		Else 
			FILTER KEYSTROKE("•")
		End if 
		
		// An Arrow key has been pressed
		// Do nothing, but accept the keystroke
	: (Character code(Keystroke)=Left arrow key)
	: (Character code(Keystroke)=Right arrow key)
	: (Character code(Keystroke)=Up arrow key)
	: (Character code(Keystroke)=Down arrow key)
		//
	Else 
		// Do not accept characters other than letters, digits, space and dash
		FILTER KEYSTROKE("")
End case 

// Return the value for the next keystroke handling
$currentValue_ptr->:=$newValue_t

// Is the value now different?
$valueChanged_b:=($newValue_t#$currentValue_ptr->)
