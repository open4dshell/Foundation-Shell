//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: ChoiceList (dialog title; ->text array) --> Number

// Reroutes ChoiceList calls to the new Fnd_List component.
// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $inDialogTitle_t : Text : The dialog title
//   $array_ptr : Pointer : The options to display

// Returns: 
//   $selectedElement_i : Longint : The selected element

// Created by Dave Batton on Mar 4, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inDialogTitle_t : Text; $array_ptr : Pointer)->$selectedElement_i : Integer

var $position_i : Integer
var $dialogTitle_t; $windowTitle_t : Text

$dialogTitle_t:=$inDialogTitle_t
// We ignore the Help parameter for now.
// We ignore the Icon parameter.

Fnd_Cmpt_Init

$position_i:=Position("|"; $dialogTitle_t)
If ($position_i=0)
	$windowTitle_t:=Substring($dialogTitle_t; 1; ($position_i-1))
	Fnd_Wnd_Title($windowTitle_t)
	$dialogTitle_t:=Substring($dialogTitle_t; ($position_i+1))
End if 

If (Fnd_Cmpt_GetBooleanValue("gCenterWind"))
	Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)
End if 

$selectedElement_i:=Fnd_List_ChoiceList($dialogTitle_t; $array_ptr)
