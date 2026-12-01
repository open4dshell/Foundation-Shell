//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_GeneratorDialog --> Text

// Displays a password generator dialog.

// Access: Shared

// Parameters: None

// Returns:
//   $generatedPassword_t : Text : The generated password, or "" if cancelled

// Created by Dave Batton on Mar 16, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$generatedPassword_t : Text

var $formData_o : Object
var $width_i; $height_i : Integer
var $windowTitle_t : Text

Fnd_Pswd_Init

$windowTitle_t:=Fnd_Gen_GetString("Fnd_Pswd"; "WindowTitle")

FORM GET PROPERTIES("Fnd_Pswd_Generator"; $width_i; $height_i)

Fnd_Wnd_Position(Fnd_Wnd_CenterOnScreen)
Fnd_Wnd_Title($windowTitle_t)
Fnd_Wnd_Type(Movable form dialog box)
Fnd_Wnd_OpenWindow($width_i; $height_i)

// Handed to the dialog as its Form object, so what the form method puts on it
//   is still here to be read once the dialog has closed.
$formData_o:=New object

DIALOG("Fnd_Pswd_Generator"; $formData_o)
CLOSE WINDOW

If (OK=1)
	$generatedPassword_t:=String($formData_o.password)
	
Else 
	$generatedPassword_t:=""
	
End if 
