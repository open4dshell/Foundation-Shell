//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValWrite ($path_t : Text; $code_t : Text) --> Boolean

// Writes a host method's code, keeping its attributes, and reads it back. Returns True only
//   if it reads back as written (Fnd_Gen_HookNormalise decides). The method must exist. Call it
//   only after the developer has agreed (Fnd_Gen_ConfirmHostChanges).

// Access: Private

// Parameters:
//   $path_t : Text : The method's path, as METHOD Get path gives it
//   $code_t : Text : The new code, without an //%attributes line

// Returns:
//   $written_b : Boolean : True if the code was written and reads back as written

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($path_t : Text; $code_t : Text)->$written_b : Boolean

var $oldHandler_t : Text
var $before_o; $after_o : Object
var $errors_c; $wanted_c; $found_c : Collection
var $why_t : Text
var $differs_b : Boolean
var $line_i : Integer

$before_o:=Fnd_FCS_OnValReadCode($path_t)

$why_t:=""

If ($before_o.exists && Not(Is compiled mode(*)))
	// METHOD SET CODE resets the attributes unless the code opens with the attributes line
	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	METHOD SET CODE($path_t; $before_o.attributes+$code_t; *)  // * applies to the host
	$errors_c:=Last errors
	ON ERR CALL($oldHandler_t)

	If (($errors_c=Null) || ($errors_c.length=0))
		$after_o:=Fnd_FCS_OnValReadCode($path_t)
		If ($after_o.exists)
			$wanted_c:=Fnd_Gen_HookLines($code_t; True)
			$found_c:=Fnd_Gen_HookLines($after_o.code; True)
			$written_b:=(Compare strings($found_c.join(Char(Line feed)); $wanted_c.join(Char(Line feed)); sk char codes)=0)
			
			If (Not($written_b))
				// Name the first line that differs, so the cause can be seen
				$why_t:="4D holds "+String($found_c.length)+" lines where "+String($wanted_c.length)+" were written."
				$line_i:=0
				$differs_b:=False
				While (($line_i<$wanted_c.length) && ($line_i<$found_c.length) && (Not($differs_b)))
					$differs_b:=(Compare strings($wanted_c[$line_i]; $found_c[$line_i]; sk char codes)#0)
					If ($differs_b)
						$why_t:="Line "+String($line_i+1)+" was written as \""+$wanted_c[$line_i]+"\" and reads back as \""+$found_c[$line_i]+"\"."
					End if 
					$line_i:=$line_i+1
				End while 
			End if 
			
		Else 
			$why_t:="The method could not be read back."
		End if 
		
	Else 
		$why_t:="4D refused the change: "+JSON Stringify($errors_c)
	End if 
	
Else 
	If (Is compiled mode(*))
		$why_t:="The database is compiled."
	Else 
		$why_t:="The method could not be read."
	End if 
End if

If (Form#Null)
	Form.writeProblem:=$why_t  // Shown by Fnd_FCS_OnValAction
End if
