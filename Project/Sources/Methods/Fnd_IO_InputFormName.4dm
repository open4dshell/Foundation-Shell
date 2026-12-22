//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_InputFormName ({form name{; form object}}) --> Text

// Allows the developer to get and set the name of the input form to use.
// Pass a form object as well, such as one parsed from its form.4DForm, to show
//   that object in place of the named form. The name still identifies the form
//   (Fnd_IO_UseDialog, Fnd_IO_KeepPage, Fnd_Hook_IO_OnValidate) and must be the
//   table's form the object came from. Setting a name alone clears the object.
// A form object is always shown with DIALOG, whatever Fnd_IO_UseDialog says.
// Set both in Fnd_Hook_IO_DisplayRecord; they apply to the current process only.

// Access: Shared

// Parameters:
//   $inFormName_t : Text : The new input form name (optional)
//   $inForm_o : Object : A form object to show in place of the named form (optional)

// Returns:
//   $inputFormName_t : Text : The input form name

// Created by Dave Batton on Aug 20, 2003
// Modified by Dave Batton on May 30, 2004
//   Now this method also returns the input form name.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-22 - optional form object, shown in place of the named form
// ----------------------------------------------------


#DECLARE($inFormName_t : Text; $inForm_o : Object)->$inputFormName_t : Text

var $numberOfParameters_i : Integer

Fnd_IO_Init

$numberOfParameters_i:=Count parameters

If ($numberOfParameters_i>=1)
	Fnd.IO.InputFormName_t:=$inFormName_t
	Fnd.IO.InputForm_o:=Null
End if

If ($numberOfParameters_i>=2)
	Fnd.IO.InputForm_o:=$inForm_o
	If (($inForm_o#Null) && ($inForm_o.name=Null))  // What Current form name returns for a form object
		$inForm_o.name:=$inFormName_t
	End if
End if

$inputFormName_t:=Fnd.IO.InputFormName_t
