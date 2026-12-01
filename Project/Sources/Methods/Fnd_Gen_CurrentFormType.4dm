//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CurrentFormType ({form type}) --> Number

// If no parameters are passed, this method returns the type of the
//   currently displayed form.  Pass a form type to set the type of the
//   currently displayed form.
// Designed specifically so we can tell if the window is displaying an input
//   form or an output form.
// 
// Can be one of these:
//   0 = Fnd_Gen_NoForm = No window
//   1 = Fnd_Gen_UnknownForm = Unknown form type
//   2 = Fnd_Gen_OutputForm = An output form
//   3 = Fnd_Gen_InputForm = An input form
//   4 = Fnd_Gen_PreferencesForm = The Preferences window
//   5 = Fnd_Gen_AboutForm = The About box

// Access: Shared

// Parameters: 
//   $inForm_i : Longint : The form type constant

// Returns: 
//   $currentFormType_i : Longint : The form type constant

// Created by Dave Batton on Nov 29, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inForm_i : Integer)->$currentFormType_i : Integer

var $formType_i : Integer

Fnd_Gen_Init

If (Count parameters>=1)
	Fnd.Gen.CurrentFormType_i:=$inForm_i
End if 

$formType_i:=Fnd.Gen.CurrentFormType_i

If (Window kind(Frontmost window)=0)
	$formType_i:=Fnd.Gen.CurrentFormType_i
End if 

$currentFormType_i:=$formType_i