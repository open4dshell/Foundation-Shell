//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_InputFormShown --> Variant

// The input form to display: the form object set with Fnd_IO_InputFormName,
//   or the form's name when there is none. Pass it to FORM SET INPUT, DIALOG
//   and Fnd_Wnd_OpenFormWindow, which take either.

// Access: Private

// Parameters: None

// Returns:
//   $form_v : Variant : The form object, or the form name

// Created by Wayne Stewart on 2026-12-22
// ----------------------------------------------------

#DECLARE()->$form_v : Variant

Fnd_IO_Init

If (Fnd.IO.InputForm_o#Null)
	$form_v:=Fnd.IO.InputForm_o
Else
	$form_v:=Fnd.IO.InputFormName_t
End if
