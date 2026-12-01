//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValCaseEnd ($lines_c : Collection; $start_i : Integer) --> Object

// Reads the Case of on a line of a method and finds its End case and its own branches,
//   skipping those of any Case nested inside it. Pass the method's lines without comments.

// Access: Private

// Parameters:
//   $lines_c : Collection : The method's lines, without comments
//   $start_i : Integer : The index of the Case of line

// Returns:
//   $case_o : Object : end (index of its End case, or -1), branches (indexes of its own
//      branch lines, the ":" lines) and else (index of its own Else line, or -1)

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($lines_c : Collection; $start_i : Integer)->$case_o : Object

var $trimmed_t : Text
var $i; $depth_i; $ifDepth_i : Integer

$case_o:=New object("end"; -1; "branches"; New collection; "else"; -1)
$depth_i:=1
$i:=$start_i+1

While (($case_o.end<0) && ($i<$lines_c.length))
	$trimmed_t:=Lowercase(Fnd_Text_Trim($lines_c[$i]))

	Case of
		: (Substring($trimmed_t; 1; 7)="case of")
			$depth_i:=$depth_i+1

		: (Substring($trimmed_t; 1; 8)="end case")
			$depth_i:=$depth_i-1
			If ($depth_i=0)
				$case_o.end:=$i
			End if

		: ($depth_i>1)

		: ((Substring($trimmed_t; 1; 3)="if ") || (Substring($trimmed_t; 1; 3)="if("))
			$ifDepth_i:=$ifDepth_i+1

		: (Substring($trimmed_t; 1; 6)="end if")
			$ifDepth_i:=$ifDepth_i-1

		: ($ifDepth_i>0)  // An If's Else is not the Case's

		: (Substring($trimmed_t; 1; 1)=":")
			$case_o.branches.push($i)

		: ($trimmed_t="else")
			$case_o.else:=$i
	End case

	$i:=$i+1
End while
