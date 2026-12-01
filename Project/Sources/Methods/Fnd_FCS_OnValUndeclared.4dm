//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValUndeclared ($code_t : Text) --> Collection

// Returns the local variables some code uses without declaring them itself, with var or a
//   C_ command, in order of first use. Comments are ignored. The hook's own $table_ptr,
//   $formName_t and $params_i are never listed.

// Access: Private

// Parameters:
//   $code_t : Text : The code, such as a body Fnd_FCS_OnValExtract would move

// Returns:
//   $undeclared_c : Collection : The names, each with its $

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($code_t : Text)->$undeclared_c : Collection

var $cr_t; $line_t; $trimmed_t; $name_t : Text
var $colon_i : Integer
var $declared_c; $used_c : Collection

$cr_t:=Char(Carriage return)
$declared_c:=New collection("$table_ptr"; "$formname_t"; "$params_i")
$used_c:=New collection

For each ($line_t; Split string(Replace string(Replace string(Fnd_IO_StripComments($code_t); $cr_t+Char(Line feed); $cr_t; *); Char(Line feed); $cr_t; *); $cr_t))
	$trimmed_t:=Lowercase(Fnd_Text_Trim($line_t))

	Case of
		: (Substring($trimmed_t; 1; 4)="var ")
			// var $a; $b : Text := $c declares $a and $b, and uses $c
			$colon_i:=Position(":"; $line_t)
			If ($colon_i=0)
				$colon_i:=Length($line_t)+1
			End if
			For each ($name_t; Fnd_FCS_OnValLocals(Substring($line_t; 1; $colon_i-1)))
				$declared_c.push(Lowercase($name_t; *))
			End for each
			$used_c.combine(Fnd_FCS_OnValLocals(Substring($line_t; $colon_i)))

		: (Substring($trimmed_t; 1; 2)="c_")
			For each ($name_t; Fnd_FCS_OnValLocals($line_t))
				$declared_c.push(Lowercase($name_t; *))
			End for each

		Else
			$used_c.combine(Fnd_FCS_OnValLocals($line_t))
	End case
End for each

$undeclared_c:=New collection
For each ($name_t; $used_c)
	If (($declared_c.indexOf(Lowercase($name_t; *))<0) && ($undeclared_c.indexOf($name_t)<0))
		$undeclared_c.push($name_t)
	End if
End for each
