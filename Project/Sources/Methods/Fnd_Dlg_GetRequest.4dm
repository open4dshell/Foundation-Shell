//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_GetRequest --> Text

// Returns the value entered by the user after displaying a Request dialog.

// Access: Shared

// Parameters: None

// Returns: 
//   $enteredValue_t : Text : The value entered by the user

// Created by Dave Batton on Jul 17, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$enteredValue_t : Text

Fnd_Dlg_Init

$enteredValue_t:=Fnd.Dlg.RequestValue_t
