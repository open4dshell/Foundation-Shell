//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityEventsTested ($code_t : Text; $events_c : Collection) --> Collection

// Lists the form event constants that some code compares with something, as in
//   Form event code=On Load, (FORM Event.code=On Clicked), ($event_i=On Validate) or the
//   tokenised On Validate:K2:3. Comments and strings are ignored. A constant that is only
//   assigned or passed, as in APPEND TO ARRAY($events_ai; On Clicked), is not listed.

// Access: Private

// Parameters:
//   $code_t : Text : The code of one method
//   $events_c : Collection : The events, from Fnd_FCS_SanityEventMap

// Returns:
//   $tested_c : Collection : The constants tested, as named in $events_c (such as "On Load")

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($code_t : Text; $events_c : Collection)->$tested_c : Collection

var $work_t; $line_t; $constant_t : Text
var $i; $pos_i; $len_i; $start_i; $end_i; $at_i; $char_i; $length_i : Integer
var $compared_b; $boundary_b : Boolean
var $event_o : Object
var $parts_c; $kept_c; $lines_c; $sorted_c : Collection

$tested_c:=New collection

//MARK: Comments and strings out
$work_t:=Fnd_IO_StripComments($code_t)
$work_t:=Replace string($work_t; Char(Carriage return)+Char(Line feed); Char(Carriage return))
$work_t:=Replace string($work_t; Char(Line feed); Char(Carriage return))

// Escaped characters go first, so that \" does not end a string
$work_t:=Replace string($work_t; "\\\\"; "")
$work_t:=Replace string($work_t; "\\\""; "")

// A string never runs past its line, so the quotes are paired line by line
$lines_c:=New collection
For each ($line_t; Split string($work_t; Char(Carriage return)))
	$parts_c:=Split string($line_t; "\"")
	$kept_c:=New collection
	For ($i; 0; ($parts_c.length-1); 2)
		$kept_c.push($parts_c[$i])
	End for
	$lines_c.push($kept_c.join(" "))
End for each
$work_t:=$lines_c.join(Char(Carriage return))

//MARK: Find the constants
// Longest first, each blanked once seen, so that On Load is not found inside On Load Record
$sorted_c:=New collection
For each ($event_o; $events_c)
	$sorted_c.push(New object("constant"; $event_o.constant; "length"; Length($event_o.constant)))
End for each
$sorted_c:=$sorted_c.orderBy("length desc")

$length_i:=Length($work_t)

For each ($event_o; $sorted_c)
	$constant_t:=$event_o.constant
	$compared_b:=False
	$start_i:=1
	$pos_i:=Position($constant_t; $work_t; $start_i; $len_i)

	While ($pos_i>0)
		$end_i:=($pos_i+$len_i)

		// A tokenised constant carries its theme and number, as in On Validate:K2:3
		If (($end_i<$length_i) && (Character code($work_t[[$end_i]])=58) && (Character code($work_t[[$end_i+1]])=75))  // :K
			$end_i:=($end_i+2)
			While (($end_i<=$length_i) && (Character code($work_t[[$end_i]])>=48) && (Character code($work_t[[$end_i]])<=58))  // 0-9 and :
				$end_i:=($end_i+1)
			End while
		End if

		// The constant ends here unless a letter, digit or underscore follows
		$boundary_b:=True
		If ($end_i<=$length_i)
			$char_i:=Character code($work_t[[$end_i]])
			$boundary_b:=Not((($char_i>=65) && ($char_i<=90)) || (($char_i>=97) && ($char_i<=122)) || (($char_i>=48) && ($char_i<=57)) || ($char_i=95))
		End if

		If ($boundary_b)
			// Compared: = (not :=, <= or >=) or # before it, or = or # after it
			$at_i:=($pos_i-1)
			While (($at_i>=1) && ((Character code($work_t[[$at_i]])=32) || (Character code($work_t[[$at_i]])=9)))
				$at_i:=($at_i-1)
			End while

			If ($at_i>=1)
				// Character codes rather than text, because = and # honour the @ wildcard
				$char_i:=Character code($work_t[[$at_i]])
				Case of
					: ($char_i=35)  // #
						$compared_b:=True

					: ($char_i=61)  // =
						If ($at_i=1)
							$compared_b:=True
						Else
							$char_i:=Character code($work_t[[$at_i-1]])
							$compared_b:=$compared_b || (($char_i#58) && ($char_i#60) && ($char_i#62))  // not :=, <= or >=
						End if
				End case
			End if

			$at_i:=$end_i
			While (($at_i<=$length_i) && ((Character code($work_t[[$at_i]])=32) || (Character code($work_t[[$at_i]])=9)))
				$at_i:=($at_i+1)
			End while

			If ($at_i<=$length_i)
				If ((Character code($work_t[[$at_i]])=61) || (Character code($work_t[[$at_i]])=35))
					$compared_b:=True
				End if
			End if

			$work_t:=Substring($work_t; 1; ($pos_i-1))+(" "*($end_i-$pos_i))+Substring($work_t; $end_i)
		End if

		$start_i:=$end_i
		$pos_i:=Position($constant_t; $work_t; $start_i; $len_i)
	End while

	If ($compared_b)
		$tested_c.push($constant_t)
	End if
End for each
