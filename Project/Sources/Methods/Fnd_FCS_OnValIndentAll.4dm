//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValIndentAll ($lines_c : Collection; $indent_t : Text) --> Collection

// Returns a copy of some lines of code with an indent put in front of each. Blank lines come
//   back empty. Trailing blank lines are left out.

// Access: Private

// Parameters:
//   $lines_c : Collection : The lines
//   $indent_t : Text : The tabs and spaces to put in front

// Returns:
//   $indented_c : Collection : The indented lines

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($lines_c : Collection; $indent_t : Text)->$indented_c : Collection

var $line_t : Text

$indented_c:=New collection

For each ($line_t; $lines_c)
	If (Length(Fnd_Text_Trim($line_t))=0)
		$indented_c.push("")
	Else
		$indented_c.push($indent_t+$line_t)
	End if
End for each

While (($indented_c.length>0) && (Length($indented_c[$indented_c.length-1])=0))
	$indented_c.remove($indented_c.length-1)
End while
