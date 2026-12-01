//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HasTypingEntries ($code_t : Text; $template_t : Text) --> Boolean

// Tests whether a typing method carries every C_XX entry of a template.
//   Spacing and comments are ignored, and so is whether the entries sit
//   inside a /* */ block.

// Access: Private

// Parameters:
//   $code_t : Text : The typing method's code
//   $template_t : Text : The code whose C_XX entries must all be present

// Returns:
//   $hasAll_b : Boolean : True when every entry of the template is present

// Created by Wayne Stewart (Claude) on 2026-10-18
// ----------------------------------------------------

#DECLARE($code_t : Text; $template_t : Text)->$hasAll_b : Boolean

var $cr_t; $body_t; $line_t : Text

$cr_t:=Char(Carriage return)
$body_t:=$cr_t+Fnd_Gen_MethodBody($code_t)+$cr_t  // Bracketed, so each entry is matched as a whole line
$hasAll_b:=True

For each ($line_t; Split string(Fnd_Gen_MethodBody($template_t); $cr_t))
	If (((Position("C_"; $line_t)=1) || (Position("var "; $line_t)=1)) && (Position($cr_t+$line_t+$cr_t; $body_t)=0))  // Typing entries and process variable declarations
		$hasAll_b:=False
	End if
End for each
