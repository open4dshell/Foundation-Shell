//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_MethodBody ($code_t) --> Text

// Reduces method code to what it does, so that two copies can be compared
//   whatever their comments, layout or line endings. Comment lines (which
//   covers the header and the //%attributes line), blank lines and every
//   space and tab are dropped; the remaining lines are joined with CR.

// Access: Private

// Parameters:
//   $code_t : Text : The method code

// Returns:
//   $body_t : Text : The normalised body

// Created by Wayne Stewart (Claude) on 2026-10-18
// ----------------------------------------------------

#DECLARE($code_t : Text)->$body_t : Text

var $cr_t; $line_t : Text
var $kept_c : Collection

$cr_t:=Char(Carriage return)
$kept_c:=New collection

// Strip spaces and tabs first, so that a comment is simply a line that now starts with //.
For each ($line_t; Split string(Replace string($code_t; Char(Line feed); $cr_t; *); $cr_t; sk ignore empty strings))
	$line_t:=Replace string(Replace string($line_t; " "; ""; *); Char(Tab); ""; *)

	If ((Length($line_t)>0) && (Position("//"; $line_t)#1))
		$kept_c.push($line_t)
	End if
End for each

$body_t:=$kept_c.join($cr_t)
