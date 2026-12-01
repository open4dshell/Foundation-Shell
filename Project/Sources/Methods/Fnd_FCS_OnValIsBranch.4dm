//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValIsBranch ($line_t : Text) --> Text

// Says what a line of code that mentions On Validate is. Pass the line without its comments.
//   "branch": a Case branch whose whole condition tests the form event against On Validate,
//      written with Form event code, Form event, Form event.code or a local variable, with
//      any spacing, tokenised or not, either way round.
//   "combined": a Case branch that tests On Validate together with something else.
//   "other": anything else, such as an If.

// Access: Private

// Parameters:
//   $line_t : Text : One line of code, without comments

// Returns:
//   $kind_t : Text : "branch", "combined" or "other"

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($line_t : Text)->$kind_t : Text

var $trimmed_t; $condition_t; $clean_t; $left_t; $right_t; $event_t; $other_t : Text
var $i; $depth_i; $code_i : Integer
var $wraps_b : Boolean
var $sides_c : Collection

$kind_t:="other"
$trimmed_t:=Fnd_Text_Trim($line_t)

If (Substring($trimmed_t; 1; 1)=":")
	$kind_t:="combined"
	$condition_t:=Replace string(Replace string(Substring($trimmed_t; 2); " "; ""; *); Char(Tab); ""; *)

	// Tokens such as :C388 and :K2:3 are dropped
	$clean_t:=""
	$i:=1
	While ($i<=Length($condition_t))
		If (($condition_t[[$i]]=":") && ($i+2<=Length($condition_t)) && (Position($condition_t[[$i+1]]; "CK"; *)>0) && (Character code($condition_t[[$i+2]])>=48) && (Character code($condition_t[[$i+2]])<=57))
			$i:=$i+2
			While (($i<=Length($condition_t)) && (((Character code($condition_t[[$i]])>=48) && (Character code($condition_t[[$i]])<=57)) || ($condition_t[[$i]]=":")))
				$i:=$i+1
			End while
		Else
			$clean_t:=$clean_t+$condition_t[[$i]]
			$i:=$i+1
		End if
	End while

	// Outer parentheses come off while they wrap the whole condition
	Repeat
		$wraps_b:=(Length($clean_t)>=2) && ($clean_t[[1]]="(") && ($clean_t[[Length($clean_t)]]=")")
		If ($wraps_b)
			$depth_i:=0
			For ($i; 1; Length($clean_t)-1)
				Case of
					: ($clean_t[[$i]]="(")
						$depth_i:=$depth_i+1
					: ($clean_t[[$i]]=")")
						$depth_i:=$depth_i-1
				End case
				If ($depth_i=0)
					$wraps_b:=False  // Closed before the end: (a)|(b)
				End if
			End for
		End if
		If ($wraps_b)
			$clean_t:=Substring($clean_t; 2; Length($clean_t)-2)
		End if
	Until (Not($wraps_b))

	$sides_c:=Split string($clean_t; "=")

	If (($sides_c.length=2) && (Position("("; $clean_t)=0) && (Position("|"; $clean_t)=0) && (Position("&"; $clean_t)=0) && (Position("#"; $clean_t)=0) && (Position("<"; $clean_t)=0) && (Position(">"; $clean_t)=0))
		$left_t:=$sides_c[0]
		$right_t:=$sides_c[1]

		Case of
			: (Compare strings($left_t; "OnValidate"; sk case insensitive)=0)
				$other_t:=$right_t
				$event_t:=$left_t
			: (Compare strings($right_t; "OnValidate"; sk case insensitive)=0)
				$other_t:=$left_t
				$event_t:=$right_t
		End case

		If (Length($event_t)>0)
			Case of
				: (Compare strings($other_t; "Formeventcode"; sk case insensitive)=0)
					$kind_t:="branch"
				: (Compare strings($other_t; "Formevent"; sk case insensitive)=0)
					$kind_t:="branch"
				: (Compare strings($other_t; "Formevent.code"; sk case insensitive)=0)
					$kind_t:="branch"
				: ((Length($other_t)>1) && (Substring($other_t; 1; 1)="$"))
					// A local such as $event_i, or $event_o.code
					$kind_t:="branch"
					For ($i; 2; Length($other_t))
						$code_i:=Character code($other_t[[$i]])
						If (Not((($code_i>=48) && ($code_i<=57)) || (($code_i>=65) && ($code_i<=90)) || (($code_i>=97) && ($code_i<=122)) || ($code_i=95) || ($code_i=46) || ($code_i>127)))
							$kind_t:="combined"
						End if
					End for
			End case
		End if
	End if
End if
