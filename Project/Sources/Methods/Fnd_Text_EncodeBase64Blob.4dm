//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_EncodeBase64Blob (->blob{; line breaks?{; line break character(s)}})

// Converts the blob to Base64, in place.

// Line breaks are inserted after every 76 characters unless the second
//   parameter says otherwise.

// Access: Shared

// Parameters:
//   $pPassedBlob : Pointer : A pointer to the blob to encode
//   $inBInsertLineBr : Boolean : Insert line breaks every 76 characters (optional, default True)
//   $inEOL_t : Text : The line break characters (optional, default a carriage return)

// Returns: Nothing

// Created by Dave Batton on Apr 10, 2005
// Based on code submitted to 4DToday.com by Peter Bozek.
// Modified by Dave Batton on Apr 10, 2005
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($pPassedBlob : Pointer; $inBInsertLineBr : Boolean; $inEOL_t : Text)

var $encoded_t; $wrapped_t; $EOL_t : Text
var $insertLineBreaks_b : Boolean
var $position_i : Integer

If (BLOB size($pPassedBlob->)>0)
	
	$insertLineBreaks_b:=True
	
	If (Count parameters>1)
		$insertLineBreaks_b:=$inBInsertLineBr
		
	End if 
	
	$EOL_t:=Char(Carriage return)
	
	If (Count parameters>2)
		
		If ($inEOL_t#"")
			$EOL_t:=$inEOL_t
			
		End if 
		
	End if 
	
	BASE64 ENCODE($pPassedBlob->; $encoded_t)
	
	If ($insertLineBreaks_b)
		
		// One break after every complete 76 characters, which leaves a trailing
		//   one when the encoding is an exact multiple of 76.
		$position_i:=1
		
		While ($position_i<=Length($encoded_t))
			$wrapped_t:=$wrapped_t+Substring($encoded_t; $position_i; 76)
			
			If (($position_i+75)<=Length($encoded_t))
				$wrapped_t:=$wrapped_t+$EOL_t
				
			End if 
			
			$position_i:=$position_i+76
			
		End while 
		
		$encoded_t:=$wrapped_t
		
	End if 
	
	TEXT TO BLOB($encoded_t; $pPassedBlob->; Mac text without length)
	
End if 
