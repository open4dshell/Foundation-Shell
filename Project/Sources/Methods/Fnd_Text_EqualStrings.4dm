//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_EqualStrings (String1; String2) --> Boolean

// Compares two strings in the most efficient manner

// Access: Shared

// Parameters: 
//   $StringOne_t : Text : String1
//   $StringTwo_t : Text : String2

// Returns: 
//   $Equal_b : Boolean : True if the strings are identical

// Created by Wayne Stewart (2024-12-03)
// ----------------------------------------------------

#DECLARE($StringOne_t : Text; $StringTwo_t : Text)->$Equal_b : Boolean

var $LengthOfStringOne_i; $LengthOfStringTwo_i : Integer

$LengthOfStringOne_i:=Length($StringOne_t)
$LengthOfStringTwo_i:=Length($StringTwo_t)

$Equal_b:=False

Case of 
	: ($LengthOfStringOne_i=0) & ($LengthOfStringTwo_i=0)
		$Equal_b:=True
		
	: ($LengthOfStringOne_i#$LengthOfStringTwo_i)
		
	: (Position($StringOne_t; $StringTwo_t; *)#1)
		
	Else 
		$Equal_b:=True
End case 