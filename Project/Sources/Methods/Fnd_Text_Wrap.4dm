//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Text_Wrap (text; max line length) --> Text

// Wraps the text into lines of at most the given length, joined by carriage
//   returns. The length is a character count, not a pixel width.

// Lines break at the last space that fits. A run with no space in it breaks
//   hard at the limit, and a carriage return already in the text ends its line
//   where it stands.

// Access: Shared

// Parameters:
//   $inRemainingText_t : Text : The text to wrap
//   $lineLength_i : Longint : Max line length of wrapped text

// Returns:
//   $wrappedText_t : Text : The wrapped text

// Routine by Marco Bernasconi <mbernasconi@befund.com>
// Created by Dave Batton on Apr 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-07 - Thread-safe: no longer calls Fnd_Text_Init

// For a pixel width against a named font, TEXT TO ARRAY is the command and
//   Fnd_Ext_TextLines already uses it. This is the character count form.
// Delete string rewrote the whole remaining text once per line and the result
//   was built by concatenation, so wrapping was quadratic twice over. Output is
//   unchanged; Test_Fnd_Text pins every case it turns on.
// ----------------------------------------------------

#DECLARE($inRemainingText_t : Text; $lineLength_i : Integer)->$wrappedText_t : Text

var $cr_t : Text
var $length_i; $start_i; $remaining_i; $scan_i; $breakAt_i; $lastIndex_i : Integer
var $lines_c : Collection

$cr_t:=Char(Carriage return)
$length_i:=Length($inRemainingText_t)
$start_i:=1
$lines_c:=New collection

While ($start_i<=$length_i)
	
	$remaining_i:=$length_i-$start_i+1
	
	If ($remaining_i<($lineLength_i+1))  // what is left fits on one line
		$lines_c.push(Substring($inRemainingText_t; $start_i))
		$start_i:=$length_i+1
		
	Else 
		
		// The last character that could be examined for this line.
		$lastIndex_i:=$start_i+$lineLength_i
		
		If ($lastIndex_i>$length_i)
			$lastIndex_i:=$length_i
			
		End if 
		
		// A carriage return within reach ends the line where it stands.
		$breakAt_i:=0
		$scan_i:=$start_i
		
		While (($scan_i<=$lastIndex_i) & ($breakAt_i=0))
			
			If ($inRemainingText_t[[$scan_i]]=$cr_t)
				$breakAt_i:=$scan_i
				
			End if 
			
			$scan_i:=$scan_i+1
			
		End while 
		
		If ($breakAt_i=0)
			
			// Otherwise the last space that fits, looked for from the far end.
			$scan_i:=$lastIndex_i
			
			While (($scan_i>=$start_i) & ($breakAt_i=0))
				
				If ($inRemainingText_t[[$scan_i]]=" ")
					$breakAt_i:=$scan_i
					
				End if 
				
				$scan_i:=$scan_i-1
				
			End while 
			
		End if 
		
		If ($breakAt_i=0)
			// No space at all, so the run breaks hard at the limit.
			$lines_c.push(Substring($inRemainingText_t; $start_i; $lineLength_i))
			$start_i:=$start_i+$lineLength_i
			
		Else 
			// The break character is consumed, not carried to the next line.
			$lines_c.push(Substring($inRemainingText_t; $start_i; $breakAt_i-$start_i))
			$start_i:=$breakAt_i+1
			
		End if 
		
	End if 
	
End while 

$wrappedText_t:=$lines_c.join($cr_t)
