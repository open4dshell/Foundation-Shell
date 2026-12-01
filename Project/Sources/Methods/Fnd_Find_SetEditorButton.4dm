//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_SetEditorButton (label{; method})

// Allows the developer to hide or modify the Query Editor button.

// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: 
//   $label_t : Text : The new label
//   $inMethod_t : Text : The method to run (optional)

// Returns: Nothing

// Created by Dave Batton on Dec 6, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($label_t : Text; $inMethod_t : Text)

Fnd_Find_Init

Fnd.Find.EditorButtonLabel_t:=$label_t

If (Count parameters>=2)
	Fnd.Find.EditorButtonMethod_t:=$inMethod_t
Else 
	Fnd.Find.EditorButtonMethod_t:=""
End if 
