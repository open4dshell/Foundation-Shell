//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValReadCode ($path_t : Text) --> Object

// Reads a host method's code, without tokens, and separates its //%attributes line from the
//   rest. Line ends in the code are carriage returns.

// Access: Private

// Parameters:
//   $path_t : Text : The method's path, as METHOD Get path gives it

// Returns:
//   $code_o : Object : exists (Boolean: it could be read), attributes (the //%attributes line
//      with its carriage return, or "") and code (the rest)

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($path_t : Text)->$code_o : Object

var $oldHandler_t; $code_t; $firstLine_t; $cr_t : Text
var $errors_c : Collection
var $break_i : Integer

$cr_t:=Char(Carriage return)
$code_o:=New object("exists"; False; "attributes"; ""; "code"; "")

$oldHandler_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")
METHOD GET CODE($path_t; $code_t; 0; *)  // 0 = no tokens; * reaches the host from the component
$errors_c:=Last errors
ON ERR CALL($oldHandler_t)

If (($errors_c=Null) || ($errors_c.length=0))
	$code_o.exists:=True
	$code_t:=Replace string(Replace string($code_t; $cr_t+Char(Line feed); $cr_t; *); Char(Line feed); $cr_t; *)
	$break_i:=Position($cr_t; $code_t)
	If ($break_i=0)
		$firstLine_t:=$code_t
	Else
		$firstLine_t:=Substring($code_t; 1; $break_i-1)
	End if

	// The same test as Fnd_Gen_HookApply
	If ((Substring($firstLine_t; 1; 2)="//") && (Position("%attributes"; $firstLine_t)>0) && (Position("%attributes"; $firstLine_t)<6))
		$code_o.attributes:=$firstLine_t+$cr_t
		$code_o.code:=Substring($code_t; Length($firstLine_t)+2)
	Else
		$code_o.code:=$code_t
	End if
End if
