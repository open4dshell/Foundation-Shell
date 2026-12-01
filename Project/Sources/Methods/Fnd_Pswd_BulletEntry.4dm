//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_BulletEntry (->visible object; ->text variable)

// Replaces typed characters with bullet characters for password entry.
// Based on the Keystroke function example in the 4D documentation.
// Requires the field's On Before Keystroke event is enabled.

// Access: Shared

// Parameters: 
//   $bulletField_ptr : Pointer : The displayed variable
//   $actualField_ptr : Pointer : The entered value

// Returns: Nothing

// Created by Dave Batton on Mar 16, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($bulletField_ptr : Pointer; $actualField_ptr : Pointer)

var $newValue_t : Text
var $start_i; $end_i : Integer


Fnd_Pswd_Init

// Get the text selection range within the enterable area
GET HIGHLIGHT($bulletField_ptr->; $start_i; $end_i)
// Start working with the current value
$newValue_t:=$actualField_ptr->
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
		
		FILTER KEYSTROKE(String(Storage.Fnd.Pswd.bulletCharacter))
		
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
$actualField_ptr->:=$newValue_t
